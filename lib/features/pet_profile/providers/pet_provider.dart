import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../auth/providers/auth_provider.dart';
import '../data/pet_repository.dart';
import '../models/pet_model.dart';

final petRepositoryProvider = Provider<PetRepository>((ref) {
  return PetRepository();
});

final petsProvider = StreamProvider.family<List<PetModel>, String?>((ref, userId) {
  final petRepository = ref.watch(petRepositoryProvider);
  if (userId == null) {
    return Stream.value([]);
  }
  return petRepository.getUserPets(userId);
});

final userPetsProvider = StreamProvider<List<PetModel>>((ref) {
  final authState = ref.watch(authStateChangesProvider);
  return authState.when(
    data: (user) {
      if (user == null) {
        return Stream.value([]);
      }
      return ref.watch(petsProvider(user.uid)).asStream();
    },
    loading: () => Stream.value([]),
    error: (_, __) => Stream.value([]),
  );
});

final petByIdProvider = FutureProvider.family<PetModel?, String>((ref, petId) async {
  final authState = ref.watch(authStateChangesProvider);
  final userId = authState.whenData((user) => user?.uid).value;

  if (userId == null) return null;

  final petRepository = ref.watch(petRepositoryProvider);
  return petRepository.getPetById(userId, petId);
});

final selectedPetProvider = StateProvider<String?>((ref) => null);

class PetNotifier extends StateNotifier<AsyncValue<void>> {
  final PetRepository _petRepository;
  final String _userId;

  PetNotifier(this._petRepository, this._userId)
      : super(const AsyncValue.data(null));

  Future<String> createPet(PetModel pet) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      return _petRepository.createPet(_userId, pet);
    });
    return '';
  }

  Future<void> updatePet(PetModel pet) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _petRepository.updatePet(_userId, pet);
    });
  }

  Future<void> deletePet(String petId) async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await _petRepository.deletePet(_userId, petId);
    });
  }
}

final petNotifierProvider =
    StateNotifierProvider.family<PetNotifier, AsyncValue<void>, String?>(
  (ref, userId) {
    final petRepository = ref.watch(petRepositoryProvider);
    if (userId == null) {
      return PetNotifier(petRepository, '');
    }
    return PetNotifier(petRepository, userId);
  },
);
