import 'package:material_ui/material_ui.dart';

class Event {
  final DateTime datetime;
  final String name;
  final String? description;
  final String category;
  final TimeOfDay? start;

  const Event({
    required this.datetime,
    required this.name,
    this.description,
    required this.category,
    this.start,
  });
}