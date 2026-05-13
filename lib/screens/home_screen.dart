import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/product_provider.dart';
import 'product_list_screen.dart';
import 'saved_items_screen.dart';
import 'profile_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1000),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Interval(0.0, 0.65, curve: Curves.easeIn)),
    );

    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Interval(0.0, 0.65, curve: Curves.easeOutBack)),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);

    return Scaffold(
      backgroundColor: Color(0xFF050505),
      appBar: AppBar(
        title: Text('ELITE STORE', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20, letterSpacing: 2)),
        actions: [
          IconButton(
            icon: Icon(Icons.person_outline),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => ProfileScreen())),
          ),
          IconButton(
            icon: Icon(provider.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => provider.toggleTheme(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildEliteBanner(),
            
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text('CATEGORIES', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 3, color: Colors.white38)),
            ),
            _buildCategoryList(),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text('DISCOVER MORE', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w900, letterSpacing: 3, color: Colors.white38)),
            ),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildDashboardCard(
                    context,
                    'SHOPPING MALL',
                    'Access 1000+ premium products',
                    Icons.shopping_bag_rounded,
                    [Color(0xFFBB86FC), Color(0xFF6200EE)],
                    () => Navigator.push(context, MaterialPageRoute(builder: (c) => ProductListScreen())),
                  ),
                  SizedBox(height: 16),
                  _buildDashboardCard(
                    context,
                    'COLLECTION',
                    'Your saved luxury picks',
                    Icons.auto_awesome,
                    [Color(0xFF03DAC6), Color(0xFF018786)],
                    () => Navigator.push(context, MaterialPageRoute(builder: (c) => SavedItemsScreen())),
                  ),
                ],
              ),
            ),
            
            SizedBox(height: 40),
            // Floating welcome text
            Center(
              child: Text(
                'EXPERIENCE THE FUTURE OF SHOPPING',
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white12, letterSpacing: 2),
              ),
            ),
            SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _buildEliteBanner() {
    return Container(
      margin: EdgeInsets.all(20),
      height: 200,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        gradient: LinearGradient(
          colors: [Color(0xFF1a1a1a), Colors.black],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [BoxShadow(color: Colors.purple.withOpacity(0.1), blurRadius: 40)],
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Stack(
        children: [
          Positioned(right: -20, bottom: -20, child: Icon(Icons.flash_on, size: 200, color: Colors.white.withOpacity(0.02))),
          Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(color: Color(0xFFBB86FC).withOpacity(0.2), borderRadius: BorderRadius.circular(8)),
                  child: Text('NEW ARRIVALS', style: TextStyle(color: Color(0xFFBB86FC), fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                ),
                SizedBox(height: 12),
                Text('UP TO 40% OFF', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, italic: true)),
                SizedBox(height: 8),
                Text('Elite Electronics Summer Sale', style: TextStyle(color: Colors.white38, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryList() {
    final cats = [
      {'n': 'Laptop', 'i': Icons.laptop},
      {'n': 'Mobile', 'i': Icons.phone_iphone},
      {'n': 'Watch', 'i': Icons.watch},
      {'n': 'Audio', 'i': Icons.headset},
    ];
    return Container(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20),
        itemCount: cats.length,
        itemBuilder: (context, i) => Container(
          width: 90,
          margin: EdgeInsets.only(right: 16),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.03),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.white.withOpacity(0.05)),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(cats[i]['i'] as IconData, color: Color(0xFFBB86FC), size: 26),
              SizedBox(height: 8),
              Text(cats[i]['n'] as String, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w900, color: Colors.white60)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDashboardCard(BuildContext context, String title, String sub, IconData icon, List<Color> colors, VoidCallback tap) {
    return InkWell(
      onTap: tap,
      borderRadius: BorderRadius.circular(32),
      child: Container(
        padding: EdgeInsets.all(24),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(32),
          gradient: LinearGradient(colors: colors, begin: Alignment.topLeft, end: Alignment.bottomRight),
          boxShadow: [BoxShadow(color: colors.first.withOpacity(0.3), blurRadius: 20, offset: Offset(0, 8))],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(16)),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: 1)),
                  Text(sub, style: TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
          ],
        ),
      ),
    );
  }
}
