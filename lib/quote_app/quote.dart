class Quote {
  final String text;
  final String from;

  // Constructor
  Quote({required this.text, required this.from});
  // Convert JSON to Quote Object

  factory Quote.fromJson(Map<String, dynamic> json) {
    return Quote(text: json['text'], from: json['from']);
  }
}
