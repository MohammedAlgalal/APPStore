import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';
import '../database/db_helper.dart';

class ProductProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  final DbHelper _dbHelper = DbHelper();

  List<Product> _products = [];
  List<Product> _favorites = [];
  List<String> _categories = ['All'];
  
  bool isLoading = false;
  bool isFavoritesLoading = false;
  String? errorMessage;
  String selectedCategory = 'All';
  String searchQuery = '';
  String sortBy = 'default';
  bool isDarkMode = false;
  bool isGridView = true;

  List<Product> get products => _products;
  List<Product> get favorites => _favorites;
  List<String> get categories => _categories;

  List<Product> get displayedProducts {
    List<Product> filtered = List.from(_products);

    // Filter by Category is handled via API call usually, but we keep local logic if needed
    
    // Sort
    if (sortBy == 'Price: Low to High') {
      filtered.sort((a, b) => a.price.compareTo(b.price));
    } else if (sortBy == 'Price: High to Low') {
      filtered.sort((a, b) => b.price.compareTo(a.price));
    } else if (sortBy == 'Top Rated') {
      filtered.sort((a, b) => b.rating.compareTo(a.rating));
    }

    return filtered;
  }

  Future<void> fetchProducts() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      if (selectedCategory == 'All') {
        _products = await _apiService.fetchAllProducts();
      } else {
        _products = await _apiService.fetchByCategory(selectedCategory);
      }
      await syncWithFavorites();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> refreshProducts() async {
    await fetchProducts();
  }

  Future<void> fetchCategories() async {
    try {
      final cats = await _apiService.fetchCategories();
      _categories = ['All', ...cats];
      notifyListeners();
    } catch (e) {
      print('Error fetching categories: $e');
    }
  }

  Future<void> filterByCategory(String category) async {
    selectedCategory = category;
    await fetchProducts();
  }

  Future<void> searchProducts(String query) async {
    searchQuery = query;
    if (query.isEmpty) {
      await fetchProducts();
      return;
    }

    isLoading = true;
    notifyListeners();

    try {
      _products = await _apiService.searchProducts(query);
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void sortProducts(String sortType) {
    sortBy = sortType;
    notifyListeners();
  }

  void toggleTheme() {
    isDarkMode = !isDarkMode;
    notifyListeners();
  }

  void toggleView() {
    isGridView = !isGridView;
    notifyListeners();
  }

  // Favorites logic
  Future<void> fetchFavorites() async {
    isFavoritesLoading = true;
    notifyListeners();
    _favorites = await _dbHelper.getFavorites();
    isFavoritesLoading = false;
    notifyListeners();
  }

  Future<bool> toggleFavorite(Product product) async {
    final isFav = await _dbHelper.isFavorite(product.id);
    if (isFav) {
      await _dbHelper.deleteFavorite(product.id);
      _favorites.removeWhere((p) => p.id == product.id);
      notifyListeners();
      return false;
    } else {
      final success = await _dbHelper.insertFavorite(product);
      if (success) {
        _favorites.add(product);
        notifyListeners();
        return true;
      }
      return false;
    }
  }

  Future<void> removeFavorite(int id) async {
    await _dbHelper.deleteFavorite(id);
    _favorites.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  Future<bool> checkIsFavorite(int id) async {
    return await _dbHelper.isFavorite(id);
  }

  Future<void> syncWithFavorites() async {
    // This could update local state if products change
    _favorites = await _dbHelper.getFavorites();
  }
}
