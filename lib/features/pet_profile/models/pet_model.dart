import 'package:cloud_firestore/cloud_firestore.dart';
import 'reminder.dart';
import 'document.dart';

class PetModel {
  final String id;
  final String name;
  final String breed;
  final String species; // dog, cat, fish, etc.
  final DateTime dateOfBirth;
  final String gender; // male / female
  final String size; // small / medium / large
  final double weight;
  final String weightUnit; // kg / lbs
  final List<String> personalities;
  final bool hasVaccinations;
  final List<String> allergies;
  final String? medicalCondition;
  final String? vaccinationCardUrl;
  final String? photoUrl;
  final DateTime? nextVaccinationDue;
  final List<Reminder> reminders;
  final List<String> photoUrls;
  final List<Document> documents;
  final DateTime createdAt;

  PetModel({
    required this.id,
    required this.name,
    required this.breed,
    required this.species,
    required this.dateOfBirth,
    required this.gender,
    required this.size,
    required this.weight,
    required this.weightUnit,
    required this.personalities,
    required this.hasVaccinations,
    required this.allergies,
    this.medicalCondition,
    this.vaccinationCardUrl,
    this.photoUrl,
    this.nextVaccinationDue,
    required this.reminders,
    required this.photoUrls,
    required this.documents,
    required this.createdAt,
  });

  factory PetModel.fromMap(Map<String, dynamic> map) {
    return PetModel(
      id: map['id'] as String? ?? '',
      name: map['name'] as String? ?? '',
      breed: map['breed'] as String? ?? '',
      species: map['species'] as String? ?? '',
      dateOfBirth: (map['dateOfBirth'] as Timestamp?)?.toDate() ?? DateTime.now(),
      gender: map['gender'] as String? ?? '',
      size: map['size'] as String? ?? '',
      weight: (map['weight'] as num?)?.toDouble() ?? 0.0,
      weightUnit: map['weightUnit'] as String? ?? 'kg',
      personalities: List<String>.from(map['personalities'] as List<dynamic>? ?? []),
      hasVaccinations: map['hasVaccinations'] as bool? ?? false,
      allergies: List<String>.from(map['allergies'] as List<dynamic>? ?? []),
      medicalCondition: map['medicalCondition'] as String?,
      vaccinationCardUrl: map['vaccinationCardUrl'] as String?,
      photoUrl: map['photoUrl'] as String?,
      nextVaccinationDue: (map['nextVaccinationDue'] as Timestamp?)?.toDate(),
      reminders: (map['reminders'] as List<dynamic>? ?? [])
          .map((r) => Reminder.fromMap(r as Map<String, dynamic>))
          .toList(),
      photoUrls: List<String>.from(map['photoUrls'] as List<dynamic>? ?? []),
      documents: (map['documents'] as List<dynamic>? ?? [])
          .map((d) => Document.fromMap(d as Map<String, dynamic>))
          .toList(),
      createdAt: (map['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'breed': breed,
      'species': species,
      'dateOfBirth': Timestamp.fromDate(dateOfBirth),
      'gender': gender,
      'size': size,
      'weight': weight,
      'weightUnit': weightUnit,
      'personalities': personalities,
      'hasVaccinations': hasVaccinations,
      'allergies': allergies,
      'medicalCondition': medicalCondition,
      'vaccinationCardUrl': vaccinationCardUrl,
      'photoUrl': photoUrl,
      'nextVaccinationDue': nextVaccinationDue != null ? Timestamp.fromDate(nextVaccinationDue!) : null,
      'reminders': reminders.map((r) => r.toMap()).toList(),
      'photoUrls': photoUrls,
      'documents': documents.map((d) => d.toMap()).toList(),
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  PetModel copyWith({
    String? id,
    String? name,
    String? breed,
    String? species,
    DateTime? dateOfBirth,
    String? gender,
    String? size,
    double? weight,
    String? weightUnit,
    List<String>? personalities,
    bool? hasVaccinations,
    List<String>? allergies,
    String? medicalCondition,
    String? vaccinationCardUrl,
    String? photoUrl,
    DateTime? nextVaccinationDue,
    List<Reminder>? reminders,
    List<String>? photoUrls,
    List<Document>? documents,
    DateTime? createdAt,
  }) {
    return PetModel(
      id: id ?? this.id,
      name: name ?? this.name,
      breed: breed ?? this.breed,
      species: species ?? this.species,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      size: size ?? this.size,
      weight: weight ?? this.weight,
      weightUnit: weightUnit ?? this.weightUnit,
      personalities: personalities ?? this.personalities,
      hasVaccinations: hasVaccinations ?? this.hasVaccinations,
      allergies: allergies ?? this.allergies,
      medicalCondition: medicalCondition ?? this.medicalCondition,
      vaccinationCardUrl: vaccinationCardUrl ?? this.vaccinationCardUrl,
      photoUrl: photoUrl ?? this.photoUrl,
      nextVaccinationDue: nextVaccinationDue ?? this.nextVaccinationDue,
      reminders: reminders ?? this.reminders,
      photoUrls: photoUrls ?? this.photoUrls,
      documents: documents ?? this.documents,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
