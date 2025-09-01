class NoteModel {
  String headline;
  String description;
  DateTime time;
//constructor to receive data inside it
  NoteModel({
    required this.headline,
    required this.description,
    required this.time,
  });

  // Convert JSON to NoteModel (get from firebase to ui)
  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      headline: json['headline'] as String,
      description: json['description'] as String,
      time: DateTime.parse(json['time']),
    );
  }

  // Convert NoteModel to JSON(set from ui to firebase)
  Map<String, dynamic> toJson() {
    return {
      'headline': headline,
      'description': description,
      'time': time.toIso8601String(),
    };
  }
}
