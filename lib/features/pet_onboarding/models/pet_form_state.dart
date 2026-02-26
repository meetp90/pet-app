class PetFormState {
  final String name;
  final String breed;
  final DateTime? dateOfBirth;
  final String gender;
  final String size;
  final double weight;
  final String weightUnit;
  final List<String> personalities;
  final bool hasVaccinations;
  final List<String> allergies;
  final String? medicalCondition;
  final String? vaccinationCardPath;

  const PetFormState({
    this.name = '',
    this.breed = '',
    this.dateOfBirth,
    this.gender = '',
    this.size = '',
    this.weight = 0.0,
    this.weightUnit = 'kg',
    this.personalities = const [],
    this.hasVaccinations = false,
    this.allergies = const [],
    this.medicalCondition,
    this.vaccinationCardPath,
  });

  PetFormState copyWith({
    String? name,
    String? breed,
    DateTime? dateOfBirth,
    String? gender,
    String? size,
    double? weight,
    String? weightUnit,
    List<String>? personalities,
    bool? hasVaccinations,
    List<String>? allergies,
    String? medicalCondition,
    String? vaccinationCardPath,
  }) {
    return PetFormState(
      name: name ?? this.name,
      breed: breed ?? this.breed,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      gender: gender ?? this.gender,
      size: size ?? this.size,
      weight: weight ?? this.weight,
      weightUnit: weightUnit ?? this.weightUnit,
      personalities: personalities ?? this.personalities,
      hasVaccinations: hasVaccinations ?? this.hasVaccinations,
      allergies: allergies ?? this.allergies,
      medicalCondition: medicalCondition ?? this.medicalCondition,
      vaccinationCardPath: vaccinationCardPath ?? this.vaccinationCardPath,
    );
  }
}
