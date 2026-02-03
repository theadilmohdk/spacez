class AppValidator{
  static String? Function(String?)? fieldValidator = (value) {
    if (value!.isEmpty) {
      return '* Please fill this field';
    } else {
      return null;
    }
  };
}