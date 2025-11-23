class EventModel {
  String title;
  String date;
  String category;
  String? personName;
  String? budget;

  EventModel({
    required this.title,
    required this.date,
    required this.category,
    this.personName,
    this.budget,
  });
}
