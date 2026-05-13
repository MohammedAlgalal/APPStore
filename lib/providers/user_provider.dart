import 'package:flutter/material.dart';

class UserModel {
  final String uid;
  String displayName;
  String email;
  String photoUrl;
  String bio;
  String location;

  UserModel({
    required this.uid,
    required this.displayName,
    required this.email,
    required this.photoUrl,
    this.bio = 'Flutter Enthusiast & Tech Shopper',
    this.location = 'California, USA',
  });
}

class UserProvider extends ChangeNotifier {
  UserModel? _user;
  bool _isLoggedIn = false;

  UserModel? get user => _user;
  bool get isLoggedIn => _isLoggedIn;

  void login(String email, String password) {
    // Mock login logic
    _user = UserModel(
      uid: '123',
      displayName: 'Alex Johnson',
      email: email,
      photoUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=Alex',
    );
    _isLoggedIn = true;
    notifyListeners();
  }

  void register(String name, String email, String password) {
    _user = UserModel(
      uid: '124',
      displayName: name,
      email: email,
      photoUrl: 'https://api.dicebear.com/7.x/avataaars/svg?seed=$name',
    );
    _isLoggedIn = true;
    notifyListeners();
  }

  void logout() {
    _user = null;
    _isLoggedIn = false;
    notifyListeners();
  }

  void updateProfile({String? name, String? bio, String? avatarUrl}) {
    if (_user != null) {
      if (name != null) _user!.displayName = name;
      if (bio != null) _user!.bio = bio;
      if (avatarUrl != null) _user!.photoUrl = avatarUrl;
      notifyListeners();
    }
  }
}
