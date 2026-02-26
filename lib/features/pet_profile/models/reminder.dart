import 'package:cloud_firestore/cloud_firestore.dart';

class Reminder {
  final String id;
  final DateTime date;
  final String service;
  final String providerName;

  Reminder({
    required this.id,
    required this.date,
    required this.service,
    required this.providerName,
  });

  factory Reminder.fromMap(Map<String, dynamic> map) {
    return Reminder(
      id: map['id'] as String? ?? '',
      date: (map['date'] as Timestamp?)?.toDate() ?? DateTime.now(),
      service: map['service'] as String? ?? '',
      providerName: map['providerName'] as String? ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': Timestamp.fromDate(date),
      'service': service,
      'providerName': providerName,
    };
  }
}
