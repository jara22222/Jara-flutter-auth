class Userhandler {
  String? validate(String? value) {
    if (value == null || value.isEmpty) {
      return "Please enter some values";
    }
    return null;
  }
}
