import 'package:firebase_database/firebase_database.dart';

class FirebaseService {
  final DatabaseReference _database = FirebaseDatabase.instance.ref();

  Future<void> saveMessage({
    required String name,
    required String email,
    required String message,
  }) async {
    try {
      final messageRef = _database.child('messages').push();
      await messageRef.set({
        'name': name,
        'email': email,
        'message': message,
        'timestamp': DateTime.now().toIso8601String(),
        'read': false,
      });
    } catch (e) {
      throw Exception('Failed to save message: ');
    }
  }
}
