class Lead {
  final String name;
  final String date;
  final bool isNew;

  Lead({
    required this.name,
    required this.date,
    this.isNew = false,
  });
}
