import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/product.dart';
import '../providers/product_provider.dart';
import '../providers/cart_provider.dart';
import 'cart_screen.dart';

class ProductDetailsScreen extends StatefulWidget {
  final Product product;

  const ProductDetailsScreen({Key? key, required this.product}) : super(key: key);

  @override
  _ProductDetailsScreenState createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);
    final isFavorite = provider.favorites.any((p) => p.id == widget.product.id);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context, isFavorite, provider),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTitleRow(),
                  SizedBox(height: 12),
                  _buildBadges(),
                  SizedBox(height: 20),
                  _buildPriceAndRating(),
                  SizedBox(height: 24),
                  _buildSectionTitle('Description'),
                  SizedBox(height: 8),
                  _buildDescription(),
                  SizedBox(height: 24),
                  _buildSectionTitle('Availability'),
                  SizedBox(height: 8),
                  _buildStockIndicator(),
                  SizedBox(height: 100), // Space for bottom button
                ],
              ),
            ),
          ),
        ],
      ),
      bottomSheet: _buildBottomAction(context, provider, isFavorite),
    );
  }

  Widget _buildAppBar(BuildContext context, bool isFavorite, ProductProvider provider) {
    return SliverAppBar(
      expandedHeight: 340,
      pinned: true,
      backgroundColor: Colors.black,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          children: [
            Hero(
              tag: 'image-${widget.product.id}',
              child: PageView.builder(
                itemCount: widget.product.images.isNotEmpty ? widget.product.images.length : 1,
                itemBuilder: (context, index) {
                  return CachedNetworkImage(
                    imageUrl: widget.product.images.isNotEmpty 
                        ? widget.product.images[index] 
                        : widget.product.thumbnail,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  );
                },
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.black54, Colors.transparent, Colors.black87],
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        Consumer<CartProvider>(
          builder: (context, cart, _) => Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: Icon(Icons.shopping_bag_outlined),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => CartScreen())),
              ),
              if (cart.items.isNotEmpty)
                Positioned(
                  right: 8,
                  top: 10,
                  child: Container(
                    padding: EdgeInsets.all(2),
                    decoration: BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                    constraints: BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text('${cart.items.length}', style: TextStyle(fontSize: 10, color: Colors.white, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                  ),
                ),
            ],
          ),
        ),
        IconButton(
          icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
          color: isFavorite ? Colors.red : null,
          onPressed: () => provider.toggleFavorite(widget.product),
        ),
        SizedBox(width: 8),
      ],
    );
  }

  Widget _buildTitleRow() {
    return Text(
      widget.product.title,
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildBadges() {
    return Row(
      children: [
        _buildBadge(widget.product.brand, Colors.blue),
        SizedBox(width: 8),
        _buildBadge(widget.product.category, Colors.green),
      ],
    );
  }

  Widget _buildBadge(String label, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Text(
        label[0].toUpperCase() + label.substring(1),
        style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildPriceAndRating() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '\$${widget.product.price.toStringAsFixed(2)}',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).primaryColor,
          ),
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.amber.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(Icons.star, color: Colors.amber, size: 20),
              SizedBox(width: 4),
              Text(
                widget.product.rating.toString(),
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildDescription() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.product.description,
          maxLines: _isExpanded ? null : 3,
          overflow: _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          style: TextStyle(color: Colors.grey[600], height: 1.5),
        ),
        TextButton(
          onPressed: () => setState(() => _isExpanded = !_isExpanded),
          child: Text(_isExpanded ? 'Show less' : 'Show more'),
          style: TextButton.styleFrom(padding: EdgeInsets.zero),
        ),
      ],
    );
  }

  Widget _buildStockIndicator() {
    final bool inStock = widget.product.stock > 0;
    final bool lowStock = widget.product.stock > 0 && widget.product.stock < 10;
    final Color color = lowStock ? Colors.orange : (inStock ? Colors.green : Colors.red);
    final String text = lowStock ? 'Low Stock (${widget.product.stock} left)' : (inStock ? 'In Stock' : 'Out of Stock');

    return Row(
      children: [
        Icon(Icons.inventory_2_outlined, color: color, size: 18),
        SizedBox(width: 8),
        Text(
          text,
          style: TextStyle(color: color, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Widget _buildBottomAction(BuildContext context, ProductProvider provider, bool isFavorite) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        border: Border(top: BorderSide(color: Colors.grey.withOpacity(0.1))),
      ),
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () async {
                  final wasAdded = await provider.toggleFavorite(widget.product);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(wasAdded ? '✅ Item saved to favorites!' : 'Item removed from favorites'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: Colors.red),
                label: Text(isFavorite ? 'Saved' : 'Wishlist', style: TextStyle(color: isFavorite ? Colors.red : null)),
                style: OutlinedButton.styleFrom(
                  minimumSize: Size(0, 56),
                  side: BorderSide(color: isFavorite ? Colors.red : Colors.grey),
                ),
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              flex: 2,
              child: ElevatedButton.icon(
                onPressed: () {
                  Provider.of<CartProvider>(context, listen: false).addItem(widget.product);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('🛍️ Added to Cart!'),
                      behavior: SnackBarBehavior.floating,
                      action: SnackBarAction(label: 'GO TO CART', onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => CartScreen()))),
                    ),
                  );
                },
                icon: Icon(Icons.add_shopping_cart),
                label: Text('Add to Cart'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).primaryColor,
                  foregroundColor: Colors.black,
                  minimumSize: Size(0, 56),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
