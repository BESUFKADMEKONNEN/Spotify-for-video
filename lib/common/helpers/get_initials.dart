String getInitials(String fullName) {
  if (fullName.isEmpty) return "";
  List<String> parts = fullName.trim().split(" ");

  String initials = parts.map((part) => part.isNotEmpty ? part[0] : "").join();

  return initials.toUpperCase().substring(
    0,
    initials.length > 2 ? 2 : initials.length,
  );
}
