import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../providers/product_provider.dart';
import '../widgets/state_widgets.dart';
import '../models/product.dart';
import 'product_details_screen.dart';

class SavedItemsScreen extends StatefulWidget {
  @override
  _SavedItemsScreenState createState() => _SavedItemsScreenState();
}

class _SavedItemsScreenState extends State<SavedItemsScreen> {
  @override
  void initState() {
    super.initState();
    // Load favorites on init
    Future.microtask(() => 
      Provider.of<ProductProvider>(context, listen: false).fetchFavorites()
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Saved Items'),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(30),
          child: Consumer<ProductProvider>(
            builder: (context, provider, _) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(
                '${provider.favorites.length} items in your wishlist',
                style: TextStyle(color: Colors.white70, fontSize: 13),
              ),
            ),
          ),
        ),
      ),
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          if (provider.isFavoritesLoading) {
            return Center(child: CircularProgressIndicator());
          }

          if (provider.favorites.isEmpty) {
            return EmptyStateWidget(
              message: 'Your wishlist is empty',
              icon: Icons.favorite_outline,
            );
          }

          return RefreshIndicator(
            onRefresh: () => provider.fetchFavorites(),
            child: ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 12),
              itemCount: provider.favorites.length,
              itemBuilder: (context, index) {
                final product = provider.favorites[index];
                return _buildFavoriteItem(context, provider, product);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildFavoriteItem(BuildContext context, ProductProvider provider, Product product) {
    return Dismissible(
      key: Key('fav_${product.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: EdgeInsets.symmetric(horizontal: 20),
        color: Colors.red,
        child: Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (direction) {
        _handleRemove(context, provider, product);
      },
      child: Card(
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: ListTile(
          onTap: () {
            // Note: Our favorite model has partial data for details, 
            // the detail screen should ideally handle partial data or fetch fresh.
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ProductDetailsScreen(product: product)),
            );
          },
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: CachedNetworkImage(
              imageUrl: product.thumbnail,
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
          ),
          title: Text(
            product.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(
            '\$${product.price.toStringAsFixed(2)}',
            style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.w600),
          ),
          trailing: IconButton(
            icon: Icon(Icons.delete_outline, color: Colors.grey),
            onPressed: () => _handleRemove(context, provider, product),
          ),
        ),
      ),
    );
  }

  void _handleRemove(BuildContext context, ProductProvider provider, Product product) async {
    final deletedItem = product;
    await provider.removeFavorite(product.id);
    
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Item removed from favorites'),
        action: SnackBarAction(
          label: 'UNDO',
          onPressed: () => provider.toggleFavorite(deletedItem),
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
