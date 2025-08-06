class UserModel {
  final String uid;
  final String email;
  final String name;
  final String userType; // 'player' or 'team'
  final DateTime createdAt;

  // Player specific fields
  final double? pricePerGame;
  final String? position;
  final String? sport;
  final List<String>? skills;
  final double? rating;
  final int? gamesPlayed;

  // Team specific fields
  final String? teamName;
  final String? level; // amateur, semi-professional
  final int? totalPlayers;

  UserModel({
    required this.uid,
    required this.email,
    required this.name,
    required this.userType,
    required this.createdAt,
    this.pricePerGame,
    this.position,
    this.sport,
    this.skills,
    this.rating,
    this.gamesPlayed,
    this.teamName,
    this.level,
    this.totalPlayers,
  });

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'name': name,
      'userType': userType,
      'createdAt': createdAt.toIso8601String(),
      if (pricePerGame != null) 'pricePerGame': pricePerGame,
      if (position != null) 'position': position,
      if (sport != null) 'sport': sport,
      if (skills != null) 'skills': skills,
      if (rating != null) 'rating': rating,
      if (gamesPlayed != null) 'gamesPlayed': gamesPlayed,
      if (teamName != null) 'teamName': teamName,
      if (level != null) 'level': level,
      if (totalPlayers != null) 'totalPlayers': totalPlayers,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      uid: map['uid'] ?? '',
      email: map['email'] ?? '',
      name: map['name'] ?? '',
      userType: map['userType'] ?? 'player',
      createdAt: DateTime.parse(map['createdAt']),
      pricePerGame: map['pricePerGame']?.toDouble(),
      position: map['position'],
      sport: map['sport'],
      skills: map['skills'] != null ? List<String>.from(map['skills']) : null,
      rating: map['rating']?.toDouble(),
      gamesPlayed: map['gamesPlayed']?.toInt(),
      teamName: map['teamName'],
      level: map['level'],
      totalPlayers: map['totalPlayers']?.toInt(),
    );
  }
}