import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;

    if (user == null) return Scaffold(body: Center(child: Text('User not found')));

    return Scaffold(
      backgroundColor: Color(0xFF0A0A0A),
      appBar: AppBar(
        title: Text('MY PROFILE'),
        actions: [
          IconButton(icon: Icon(Icons.settings_outlined), onPressed: () => _openSettings(context)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 20),
            // Avatar Section
            _buildAvatar(user),
            SizedBox(height: 20),
            Text(user.displayName, style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900)),
            Text(user.email, style: TextStyle(color: Colors.white38, fontSize: 14)),
            
            SizedBox(height: 32),
            // Bio
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                user.bio,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white70, fontStyle: FontStyle.italic),
              ),
            ),
            
            SizedBox(height: 48),
            // Stats
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStat('ORDERS', '24'),
                _buildStat('WISHLIST', '12'),
                _buildStat('REVIEWS', '5'),
              ],
            ),
            
            SizedBox(height: 48),
            // Menu Items
            _buildMenuItem(context, 'Edit Profile', Icons.edit_outlined, () => _editProfile(context)),
            _buildMenuItem(context, 'Payment Methods', Icons.credit_card_outlined, () {}),
            _buildMenuItem(context, 'Order History', Icons.history_outlined, () {}),
            _buildMenuItem(context, 'Privacy & Policy', Icons.privacy_tip_outlined, () {}),
            
            SizedBox(height: 40),
            TextButton.icon(
              onPressed: () => context.read<UserProvider>().logout(),
              icon: Icon(Icons.logout, color: Colors.redAccent),
              label: Text('LOGOUT SESSION', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
            ),
            SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatar(user) {
    return Container(
      padding: EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Color(0xFFBB86FC), width: 2),
      ),
      child: CircleAvatar(
        radius: 64,
        backgroundImage: NetworkImage(user.photoUrl),
      ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
        Text(label, style: TextStyle(color: Colors.white38, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
      ],
    );
  }

  Widget _buildMenuItem(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(color: Colors.white.withOpacity(0.05), borderRadius: BorderRadius.circular(12)),
        child: Icon(icon, color: Colors.white70, size: 20),
      ),
      title: Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
      trailing: Icon(Icons.chevron_right, color: Colors.white24),
      contentPadding: EdgeInsets.symmetric(horizontal: 24, vertical: 4),
    );
  }

  void _editProfile(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (c) => EditProfileScreen()));
  }

  void _openSettings(BuildContext context) {
    // Navigate to settings
  }
}

class EditProfileScreen extends StatefulWidget {
  @override
  _EditProfileScreenState createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _nameCtrl;
  late TextEditingController _bioCtrl;

  @override
  void initState() {
    super.initState();
    final user = context.read<UserProvider>().user!;
    _nameCtrl = TextEditingController(text: user.displayName);
    _bioCtrl = TextEditingController(text: user.bio);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('EDIT PROFILE')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            _buildAvatarSelection(),
            SizedBox(height: 40),
            TextField(controller: _nameCtrl, decoration: InputDecoration(labelText: 'Display Name')),
            SizedBox(height: 16),
            TextField(controller: _bioCtrl, maxLines: 3, decoration: InputDecoration(labelText: 'Short Bio')),
            Spacer(),
            ElevatedButton(
              onPressed: () {
                context.read<UserProvider>().updateProfile(name: _nameCtrl.text, bio: _bioCtrl.text);
                Navigator.pop(context);
              },
              child: Text('SAVE CHANGES'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatarSelection() {
    return Center(
      child: Stack(
        children: [
          CircleAvatar(radius: 60, backgroundImage: NetworkImage(context.watch<UserProvider>().user!.photoUrl)),
          Positioned(
            bottom: 0,
            right: 0,
            child: CircleAvatar(
              backgroundColor: Theme.of(context).primaryColor,
              radius: 18,
              child: IconButton(
                icon: Icon(Icons.camera_alt, size: 16, color: Colors.black),
                onPressed: () {
                  // Cycle mock avatars
                  final newAvatar = 'https://api.dicebear.com/7.x/avataaars/svg?seed=${DateTime.now().millisecondsSinceEpoch}';
                  context.read<UserProvider>().updateProfile(avatarUrl: newAvatar);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
