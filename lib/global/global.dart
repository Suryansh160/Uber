import 'package:firebase_auth/firebase_auth.dart';
import 'package:uber/models/user_model.dart';

final FirebaseAuth auth = FirebaseAuth.instance;
User? currentUser = auth.currentUser;

UserModel? currentUserInfo;
