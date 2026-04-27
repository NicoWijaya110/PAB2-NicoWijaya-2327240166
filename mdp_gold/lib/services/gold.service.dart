import 'package:firebase_database/firebase_database.dart';

class GoldService {
  final DatabaseReference database =
      FirebaseDatabase.instance.ref('Harga_emas');

  // Method untuk mendapatkan stream harga emas
  Stream<DatabaseEvent> getPrice() {
    // onValue mengembalikan stream yang mendengarkan perubahan data
    return database.onValue;
  }
}