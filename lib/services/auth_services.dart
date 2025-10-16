import 'package:firebase_auth/firebase_auth.dart';

class AuthService {


  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();


  Future<String?> signIn({
    required String email,
    required String password,
})async{
    try{
      await _auth.signInWithEmailAndPassword(
          email: email.trim(),
          password: password
      );
      return null;


    }on FirebaseAuthException catch (e){
      return _handleAuthException(e);


    }
  }

  Future<String?> register({
    required String email,
    required String password,
})async{
  try{
    UserCredential result = await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    await result.user?.sendEmailVerification();
    return null;

}on FirebaseAuthException catch (e){
return _handleAuthException(e);

  }
}

Future<void> signOut() async{
    await _auth.signOut();
}

Future<String?> resetPassword({required String email}) async{
    try{
      await _auth.sendPasswordResetEmail(email: email.trim());
      return null;
    }on FirebaseAuthException catch (e){
      return _handleAuthException(e);
    }
}


  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'No User Found With this Email';
      case 'wrong-password':
        return 'wrong-password';
      case 'email-already-in-use':
        return 'An Acount already exist with this email';
      case 'invalid-emali':
        return 'The Email address is invalid';
      case 'weak-password':
        return 'The Password is too weak';
      case 'operation-not-allowed':
        return 'Operation not allowed. Please Contact Support';
      case 'user-dasabled':
        return 'This User account has been disabled';
        default:
          return 'an error occured. Please try again';



    }
  }

}