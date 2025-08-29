class UserModel {
  String id;
  String name;
  String email;
  List<String> favouriteEventsID;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.favouriteEventsID,
  });

  UserModel.fromJson(Map<String, dynamic> json)
    : this(
        id: json['id'],
        name: json['name'],
        email: json['email'],
        favouriteEventsID: (json['favouriteEventsID'] as List).cast<String>(),
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'email': email,
    'favouriteEventsID': favouriteEventsID,
  };
}
