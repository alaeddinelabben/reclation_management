class Client {
  final String id;
  final String name;
  final String phone;
  final String cin;
  final String offer;
  final String status;
  final String joinDate;
  final String city;

  const Client({
    required this.id,
    required this.name,
    required this.phone,
    required this.cin,
    required this.offer,
    required this.status,
    required this.joinDate,
    required this.city,
  });
}

class Reclamation {
  final String id;
  final String clientId;
  final String subject;
  final String description;
  final String status;
  final String priority;
  final String date;
  final String? imagePath;

  const Reclamation({
    required this.id,
    required this.clientId,
    required this.subject,
    required this.description,
    required this.status,
    required this.priority,
    required this.date,
    this.imagePath,
  });

  Reclamation copyWith({
    String? id,
    String? clientId,
    String? subject,
    String? description,
    String? status,
    String? priority,
    String? date,
    String? imagePath,
  }) {
    return Reclamation(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      subject: subject ?? this.subject,
      description: description ?? this.description,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      date: date ?? this.date,
      imagePath: imagePath ?? this.imagePath,
    );
  }
}
