class AuthErrorHandler {
  static String message(String code){
     switch (code) {
      case 'email-already-in-use':
        return 'This phone number is already registered';
      case 'weak-password':
        return 'Password is too weak (at least 6 characters)';
      case 'invalid-credential':
      case 'user-not-found':
      case 'wrong-password':
        return 'Phone number or password is incorrect';
      case 'invalid-email':
        return 'Invalid phone number';
      case 'network-request-failed':
        return 'No internet connection';
      default:
        return 'Something went wrong, please try again';
  }
}
}