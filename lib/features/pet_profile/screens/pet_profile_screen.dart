import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/bottom_nav_bar.dart';
import '../models/pet_model.dart';
import '../providers/pet_provider.dart';

class PetProfileScreen extends ConsumerWidget {
  final String petId;

  const PetProfileScreen({
    Key? key,
    required this.petId,
  }) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final petAsync = ref.watch(petByIdProvider(petId));

    return Scaffold(
      body: petAsync.when(
        data: (pet) {
          if (pet == null) {
            return const Center(
              child: Text('Pet not found'),
            );
          }
          return _buildPetProfile(context, pet);
        },
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),
        error: (error, stackTrace) => Center(
          child: Text('Error: $error'),
        ),
      ),
      bottomNavigationBar: const BottomNavBar(selectedIndex: 1),
    );
  }

  Widget _buildPetProfile(BuildContext context, PetModel pet) {
    final dateFormat = DateFormat('MMM dd, yyyy');

    return CustomScrollView(
      slivers: [
        // Cover photo
        SliverAppBar(
          expandedHeight: 300,
          pinned: true,
          flexibleSpace: FlexibleSpaceBar(
            background: Stack(
              fit: StackFit.expand,
              children: [
                Container(
                  color: AppColors.lightGrey,
                  child: pet.photoUrl != null
                      ? Image.network(
                          pet.photoUrl!,
                          fit: BoxFit.cover,
                        )
                      : const Icon(
                          Icons.pets,
                          size: 100,
                          color: AppColors.mediumGrey,
                        ),
                ),
                Positioned(
                  bottom: 16,
                  left: 16,
                  right: 16,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      pet.name,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        // Content
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Personality Traits
                if (pet.personalities.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  const Text(
                    'Personality',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: pet.personalities
                        .map(
                          (trait) => Chip(
                            label: Text(trait),
                            backgroundColor: AppColors.lightPurple,
                            labelStyle: const TextStyle(
                              color: AppColors.purple,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
                // Health Card
                const SizedBox(height: 24),
                const Text(
                  'Health Information',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppColors.grey,
                      width: 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHealthRow('Breed', pet.breed),
                      const SizedBox(height: 12),
                      _buildHealthRow('Age', '${_calculateAge(pet.dateOfBirth)} years'),
                      const SizedBox(height: 12),
                      _buildHealthRow('Gender', pet.gender.toUpperCase()),
                      const SizedBox(height: 12),
                      _buildHealthRow('Size', pet.size),
                      const SizedBox(height: 12),
                      _buildHealthRow('Weight', '${pet.weight} ${pet.weightUnit}'),
                      const SizedBox(height: 12),
                      _buildHealthRow(
                        'Vaccinations',
                        pet.hasVaccinations ? 'Up to date' : 'Pending',
                      ),
                      if (pet.nextVaccinationDue != null) ...[
                        const SizedBox(height: 12),
                        _buildHealthRow(
                          'Next Vaccination',
                          dateFormat.format(pet.nextVaccinationDue!),
                        ),
                      ],
                    ],
                  ),
                ),
                // Allergies
                if (pet.allergies.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  const Text(
                    'Allergies',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: pet.allergies
                        .map(
                          (allergy) => Chip(
                            label: Text(allergy),
                            backgroundColor: AppColors.red.withOpacity(0.1),
                            labelStyle: const TextStyle(
                              color: AppColors.red,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
                // Medical Condition
                if (pet.medicalCondition != null && pet.medicalCondition!.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  const Text(
                    'Medical Condition',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.red.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(pet.medicalCondition!),
                  ),
                ],
                // Photos
                const SizedBox(height: 24),
                const Text(
                  'Photos',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                if (pet.photoUrls.isNotEmpty)
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    itemCount: pet.photoUrls.length + 1,
                    itemBuilder: (context, index) {
                      if (index == pet.photoUrls.length) {
                        return GestureDetector(
                          onTap: () {},
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.lightGrey,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.add_a_photo,
                              color: AppColors.primaryOrange,
                              size: 32,
                            ),
                          ),
                        );
                      }
                      return GestureDetector(
                        onTap: () {},
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(
                              image: NetworkImage(pet.photoUrls[index]),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      );
                    },
                  )
                else
                  const Text(
                    'No photos yet',
                    style: TextStyle(
                      color: AppColors.mediumGrey,
                    ),
                  ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHealthRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.mediumGrey,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  int _calculateAge(DateTime birthDate) {
    final today = DateTime.now();
    int age = today.year - birthDate.year;
    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }
    return age;
  }
}
