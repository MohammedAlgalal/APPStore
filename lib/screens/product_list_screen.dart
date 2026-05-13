import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/product_card.dart';
import '../widgets/state_widgets.dart';
import 'product_details_screen.dart';
import 'profile_screen.dart';
import 'cart_screen.dart';

class ProductListScreen extends StatefulWidget {
  @override
  _ProductListScreenState createState() => _ProductListScreenState();
}

class _ProductListScreenState extends State<ProductListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(provider.selectedCategory == 'All' ? 'ELITE STORE' : provider.selectedCategory.toUpperCase()),
        actions: [
          Consumer<CartProvider>(
            builder: (context, cart, _) => Stack(
              alignment: Alignment.center,
              children: [
                IconButton(
                  icon: Icon(Icons.shopping_bag_outlined, size: 28),
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => CartScreen())),
                ),
                if (cart.items.isNotEmpty)
                  Positioned(
                    right: 8,
                    top: 10,
                    child: Container(
                      padding: EdgeInsets.all(3),
                      decoration: BoxDecoration(color: Colors.redAccent, shape: BoxShape.circle),
                      constraints: BoxConstraints(minWidth: 16, minHeight: 16),
                      child: Text('${cart.items.length}', style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                    ),
                  ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.person_outline),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => ProfileScreen())),
          ),
          SizedBox(width: 4),
          IconButton(
            icon: Icon(provider.isGridView ? Icons.grid_view_rounded : Icons.view_agenda_outlined),
            onPressed: () => provider.toggleView(),
          ),
          SizedBox(width: 8),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          return Column(
            children: [
              // Search & Filter Header
              _buildHeader(context, provider),
              
              // Categories tab
              _buildCategoryList(provider),

              // Product List/Grid
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () => provider.refreshProducts(),
                  child: _buildProductContent(provider),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ProductProvider provider) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search products...',
                prefixIcon: Icon(Icons.search),
                suffixIcon: provider.searchQuery.isNotEmpty 
                  ? IconButton(
                      icon: Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        provider.searchProducts('');
                      },
                    )
                  : null,
              ),
              onChanged: (value) => provider.searchProducts(value),
            ),
          ),
          SizedBox(width: 8),
          _buildSortMenu(context, provider),
        ],
      ),
    );
  }

  Widget _buildSortMenu(BuildContext context, ProductProvider provider) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: PopupMenuButton<String>(
        icon: Icon(Icons.sort),
        onSelected: (value) => provider.sortProducts(value),
        itemBuilder: (context) => [
          PopupMenuItem(value: 'Default', child: Text('Default')),
          PopupMenuItem(value: 'Price: Low to High', child: Text('Price: Low to High')),
          PopupMenuItem(value: 'Price: High to Low', child: Text('Price: High to Low')),
          PopupMenuItem(value: 'Top Rated', child: Text('Top Rated')),
        ],
      ),
    );
  }

  Widget _buildCategoryList(ProductProvider provider) {
    return Container(
      height: 50,
      margin: EdgeInsets.only(bottom: 8),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 12),
        itemCount: provider.categories.length,
        itemBuilder: (context, index) {
          final category = provider.categories[index];
          final isSelected = provider.selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0),
            child: ChoiceChip(
              label: Text(category[0].toUpperCase() + category.substring(1)),
              selected: isSelected,
              onSelected: (selected) {
                if (selected) provider.filterByCategory(category);
              },
              selectedColor: Theme.of(context).primaryColor,
              labelStyle: TextStyle(color: isSelected ? Colors.white : null),
            ),
          );
        },
      ),
    );
  }

  Widget _buildProductContent(ProductProvider provider) {
    if (provider.isLoading && provider.products.isEmpty) {
      return LoadingWidget();
    }

    if (provider.errorMessage != null && provider.products.isEmpty) {
      return ErrorStateWidget(
        message: provider.errorMessage!,
        onRetry: () => provider.fetchProducts(),
      );
    }

    final products = provider.displayedProducts;

    if (products.isEmpty) {
      return EmptyStateWidget(message: 'No products found');
    }

    if (provider.isGridView) {
      return GridView.builder(
        padding: EdgeInsets.all(12),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ProductCard(
            product: product,
            isFavorite: provider.favorites.any((p) => p.id == product.id),
            onTap: () => _navigateToDetails(context, product),
            onFavoriteToggle: () => _toggleFavorite(context, provider, product),
          );
        },
      );
    } else {
      return ListView.builder(
        padding: EdgeInsets.only(bottom: 20),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ProductCard(
            product: product,
            isGridMode: false,
            isFavorite: provider.favorites.any((p) => p.id == product.id),
            onTap: () => _navigateToDetails(context, product),
            onFavoriteToggle: () => _toggleFavorite(context, provider, product),
          );
        },
      );
    }
  }

  void _navigateToDetails(BuildContext context, dynamic product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailsScreen(product: product),
      ),
    );
  }

  void _toggleFavorite(BuildContext context, ProductProvider provider, dynamic product) async {
    final wasAdded = await provider.toggleFavorite(product);
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(wasAdded ? 'Added to favorites!' : 'Removed from favorites'),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () => provider.toggleFavorite(product),
        ),
      ),
    );
  }
}
