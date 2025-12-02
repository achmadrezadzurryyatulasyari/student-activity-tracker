class Activity {
  String id;
  String name;
  String category;
  int duration;
  bool isDone;
  String notes;


  Activity({
    required this.id,
    required this.name,
    required this.category,
    required this.duration,
    required this.isDone,
    required this.notes,
  });


  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category': category,
    'duration': duration,
    'isDone': isDone,
    'notes': notes,
  };


  factory Activity.fromJson(Map<String, dynamic> json) => Activity(
    id: json['id'],
    name: json['name'],
    category: json['category'],
    duration: json['duration'],
    isDone: json['isDone'],
    notes: json['notes'],
  );
}