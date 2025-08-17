import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/categery_model.dart';

class EventModel {
  String id;
  CategoryModel categoryModel;
  String title;
  String description;
  DateTime dateTime;

  EventModel({
    this.id = '',
    required this.categoryModel,
    required this.title,
    required this.description,
    required this.dateTime,
  });

  EventModel.fromJson(Map<String, dynamic> json)
    : this(
        id: json['id'],
        categoryModel: CategoryModel.categories.firstWhere(
          (category) => category.id == json['categoryID'],
        ),
        title: json['title'],
        description: json['description'],
        dateTime: (json['timestamp'] as Timestamp).toDate(),
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'categoryID': categoryModel.id,
    'title': title,
    'description': description,
    'timestamp': Timestamp.fromDate(dateTime),
  };
}
