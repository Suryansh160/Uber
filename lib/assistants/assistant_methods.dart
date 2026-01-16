import 'package:firebase_database/firebase_database.dart';
import '/global/global.dart';
import '/models/user_model.dart';

class AssistantMethods {
  static Future<void> readCurrentOnlineUserInfo() async {
    final currentFirebaseUser = auth.currentUser;

    if (currentFirebaseUser == null) return;

    DatabaseReference userRef = FirebaseDatabase.instance
        .ref()
        .child("users")
        .child(currentFirebaseUser.uid);

    final DatabaseEvent event = await userRef.once();

    if (event.snapshot.value != null) {
      currentUserInfo = UserModel.fromSnapshot(event.snapshot);
    }
  }
}
