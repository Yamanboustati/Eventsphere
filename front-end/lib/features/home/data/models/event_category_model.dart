import '../../domain/entities/event_category.dart';

class EventCategoryModel extends EventCategory {
  const EventCategoryModel({required super.id, required super.name});

  factory EventCategoryModel.fromJson(Map<String, dynamic> json) {
    return EventCategoryModel(id: json['id'], name: json['name']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}
