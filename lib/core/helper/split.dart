class SplitName {
  static String getFirstTwoNames(String fullName) {
    List<String> nameParts = fullName.split(' ');

    return nameParts.length > 2 ? nameParts.sublist(0, 2).join(' ') : fullName;
  }
}
