import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/pet_form_state.dart';

final petOnboardingFormProvider =
    StateNotifierProvider<PetOnboardingNotifier, PetFormState>((ref) {
  return PetOnboardingNotifier();
});

final petOnboardingStepProvider =
    StateNotifierProvider<PetOnboardingStepNotifier, int>((ref) {
  return PetOnboardingStepNotifier();
});

class PetOnboardingNotifier extends StateNotifier<PetFormState> {
  PetOnboardingNotifier() : super(const PetFormState());

  void updateName(String name) {
    state = state.copyWith(name: name);
  }

  void updateBreed(String breed) {
    state = state.copyWith(breed: breed);
  }

  void updateDateOfBirth(DateTime date) {
    state = state.copyWith(dateOfBirth: date);
  }

  void updateGender(String gender) {
    state = state.copyWith(gender: gender);
  }

  void updateSize(String size) {
    state = state.copyWith(size: size);
  }

  void updateWeight(double weight) {
    state = state.copyWith(weight: weight);
  }

  void updateWeightUnit(String unit) {
    state = state.copyWith(weightUnit: unit);
  }

  void updatePersonalities(List<String> personalities) {
    state = state.copyWith(personalities: personalities);
  }

  void togglePersonality(String personality) {
    final updated = [...state.personalities];
    if (updated.contains(personality)) {
      updated.remove(personality);
    } else {
      updated.add(personality);
    }
    state = state.copyWith(personalities: updated);
  }

  void updateHasVaccinations(bool value) {
    state = state.copyWith(hasVaccinations: value);
  }

  void updateAllergies(List<String> allergies) {
    state = state.copyWith(allergies: allergies);
  }

  void toggleAllergy(String allergy) {
    final updated = [...state.allergies];
    if (updated.contains(allergy)) {
      updated.remove(allergy);
    } else {
      updated.add(allergy);
    }
    state = state.copyWith(allergies: updated);
  }

  void updateMedicalCondition(String? condition) {
    state = state.copyWith(medicalCondition: condition);
  }

  void updateVaccinationCardPath(String? path) {
    state = state.copyWith(vaccinationCardPath: path);
  }

  void reset() {
    state = const PetFormState();
  }
}

class PetOnboardingStepNotifier extends StateNotifier<int> {
  PetOnboardingStepNotifier() : super(1);

  void nextStep() {
    if (state < 6) {
      state = state + 1;
    }
  }

  void previousStep() {
    if (state > 1) {
      state = state - 1;
    }
  }

  void goToStep(int step) {
    if (step >= 1 && step <= 6) {
      state = step;
    }
  }

  void reset() {
    state = 1;
  }
}
