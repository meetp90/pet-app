import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/pet_model.dart';

class PetRepository {
  final FirebaseFirestore _firestore;

  PetRepository({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  /// Get stream of user's pets
  Stream<List<PetModel>> getUserPets(String userId) {
    return _firestore
        .collection('users')
        .doc(userId)
        .collection('pets')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => PetModel.fromMap({...doc.data(), 'id': doc.id}))
          .toList();
    });
  }

  /// Get single pet by ID
  Future<PetModel?> getPetById(String userId, String petId) async {
    try {
      final doc = await _firestore
          .collection('users')
          .doc(userId)
          .collection('pets')
          .doc(petId)
          .get();

      if (doc.exists) {
        return PetModel.fromMap({...doc.data() as Map<String, dynamic>, 'id': doc.id});
      }
      return null;
    } catch (e) {
      rethrow;
    }
  }

  /// Create a new pet
  Future<String> createPet(String userId, PetModel pet) async {
    try {
      final docRef = await _firestore
          .collection('users')
          .doc(userId)
          .collection('pets')
          .add(pet.toMap());
      return docRef.id;
    } catch (e) {
      rethrow;
    }
  }

  /// Update an existing pet
  Future<void> updatePet(String userId, PetModel pet) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('pets')
          .doc(pet.id)
          .update(pet.toMap());
    } catch (e) {
      rethrow;
    }
  }

  /// Delete a pet
  Future<void> deletePet(String userId, String petId) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('pets')
          .doc(petId)
          .delete();
    } catch (e) {
      rethrow;
    }
  }

  /// Update pet photo URL
  Future<void> updatePetPhotoUrl(
    String userId,
    String petId,
    String photoUrl,
  ) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('pets')
          .doc(petId)
          .update({'photoUrl': photoUrl});
    } catch (e) {
      rethrow;
    }
  }

  /// Add photo URL to pet's photo URLs list
  Future<void> addPhotoUrl(
    String userId,
    String petId,
    String photoUrl,
  ) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('pets')
          .doc(petId)
          .update({
        'photoUrls': FieldValue.arrayUnion([photoUrl]),
      });
    } catch (e) {
      rethrow;
    }
  }

  /// Remove photo URL from pet's photo URLs list
  Future<void> removePhotoUrl(
    String userId,
    String petId,
    String photoUrl,
  ) async {
    try {
      await _firestore
          .collection('users')
          .doc(userId)
          .collection('pets')
          .doc(petId)
          .update({
        'photoUrls': FieldValue.arrayRemove([photoUrl]),
      });
    } catch (e) {
      rethrow;
    }
  }
}
