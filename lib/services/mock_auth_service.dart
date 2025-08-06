import '../models/user_model.dart';

class MockAuthService {
  UserModel? _currentUser;
  
  Stream<UserModel?> get authStateChanges => Stream.value(_currentUser);
  
  UserModel? get currentUser => _currentUser;

  Future<UserModel?> signUp({
    required String email,
    required String password,
    required String name,
    required String userType,
    double? pricePerGame,
    String? position,
    String? sport,
    String? teamName,
    String? level,
  }) async {
    await Future.delayed(Duration(seconds: 2)); // Simulate network delay
    
    // Simulate validation
    if (email.isEmpty || password.isEmpty || name.isEmpty) {
      throw 'Please fill in all required fields';
    }
    
    if (!email.contains('@')) {
      throw 'Please enter a valid email address';
    }
    
    if (password.length < 6) {
      throw 'Password must be at least 6 characters';
    }
    
    if (userType == 'player' && (pricePerGame == null || pricePerGame <= 0)) {
      throw 'Please enter a valid price per game';
    }
    
    if (userType == 'team' && (teamName == null || teamName.isEmpty)) {
      throw 'Please enter a team name';
    }
    
    _currentUser = UserModel(
      uid: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      name: name,
      userType: userType,
      createdAt: DateTime.now(),
      pricePerGame: pricePerGame,
      position: position,
      sport: sport,
      teamName: teamName,
      level: level,
      gamesPlayed: 0,
      rating: 0.0,
    );
    
    return _currentUser;
  }

  Future<UserModel?> signIn({
    required String email,
    required String password,
  }) async {
    await Future.delayed(Duration(seconds: 2)); // Simulate network delay
    
    // Simulate validation - reject empty fields or invalid email
    if (email.isEmpty || password.isEmpty) {
      throw 'Please fill in all fields';
    }
    
    if (!email.contains('@')) {
      throw 'Please enter a valid email address';
    }
    
    if (password.length < 6) {
      throw 'Password must be at least 6 characters';
    }
    
    // Mock successful login
    _currentUser = UserModel(
      uid: DateTime.now().millisecondsSinceEpoch.toString(),
      email: email,
      name: 'Alex Rodriguez',
      userType: 'player',
      createdAt: DateTime.now(),
      pricePerGame: 75,
      position: 'Forward',
      sport: 'Football',
      gamesPlayed: 28,
      rating: 4.7,
    );
    
    return _currentUser;
  }

  Future<void> signOut() async {
    _currentUser = null;
  }

  Future<UserModel?> getCurrentUserData() async {
    return _currentUser ?? UserModel(
      uid: '1',
      email: 'demo@sportsconnect.com',
      name: 'Demo User',
      userType: 'player',
      createdAt: DateTime.now(),
      pricePerGame: 50,
      position: 'Forward', 
      sport: 'Football',
      gamesPlayed: 25,
      rating: 4.7,
    );
  }
}