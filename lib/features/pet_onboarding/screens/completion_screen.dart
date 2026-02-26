import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/primary_button.dart';
import '../../shared/widgets/progress_step_bar.dart';
import '../../pet_profile/models/pet_model.dart';
import '../../pet_profile/providers/pet_provider.dart';
import '../providers/pet_onboarding_provider.dart';
import '../../auth/providers/auth_provider.dart';

class CompletionScreen extends ConsumerStatefulWidget {
  const CompletionScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<CompletionScreen> createState() => _CompletionScreenState();
}

class _CompletionScreenState extends ConsumerState<CompletionScreen> {
  bool _isSaving = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ProgressStepBar(currentStep: 6, totalSteps: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 48),
                  // Success icon
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: AppColors.green.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check_circle,
                      size: 60,
                      color: AppColors.green,
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Welcome to Your Pet\'s Profile!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Your pet profile is all set. You can now manage appointments, track health, and share special moments.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.mediumGrey,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 48),
                  const Text(
                    'Next Steps:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: const BoxDecoration(
                          color: AppColors.primaryOrange,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text(
                            '1',
                            style: TextStyle(
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Add pet photos and memories',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: const BoxDecoration(
                          color: AppColors.primaryOrange,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text(
                            '2',
                            style: TextStyle(
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Schedule upcoming appointments',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 24,
                        height: 24,
                        decoration: const BoxDecoration(
                          color: AppColors.primaryOrange,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text(
                            '3',
                            style: TextStyle(
                              color: AppColors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Track health records and documents',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 48),
                  PrimaryButton(
                    label: 'Save Pet & Continue',
                    isLoading: _isSaving,
                    onPressed: () async {
                      setState(() {
                        _isSaving = true;
                      });

                      try {
                        final formState = ref.read(petOnboardingFormProvider);
                        final authState = ref.read(authStateChangesProvider);

                        final userId = authState.whenData((user) => user?.uid).value;

                        if (userId != null) {
                          final pet = PetModel(
                            id: DateTime.now().millisecondsSinceEpoch.toString(),
                            name: formState.name,
                            breed: formState.breed,
                            species: 'dog', // Default, can be extended
                            dateOfBirth: formState.dateOfBirth ?? DateTime.now(),
                            gender: formState.gender,
                            size: formState.size,
                            weight: formState.weight,
                            weightUnit: formState.weightUnit,
                            personalities: formState.personalities,
                            hasVaccinations: formState.hasVaccinations,
                            allergies: formState.allergies,
                            medicalCondition: formState.medicalCondition,
                            reminders: [],
                            photoUrls: [],
                            documents: [],
                            createdAt: DateTime.now(),
                          );

                          await ref
                              .read(petRepositoryProvider)
                              .createPet(userId, pet);

                          // Reset form and step
                          ref.read(petOnboardingFormProvider.notifier).reset();
                          ref.read(petOnboardingStepProvider.notifier).reset();

                          if (mounted) {
                            context.go('/home');
                          }
                        }
                      } catch (e) {
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Error: $e')),
                          );
                        }
                      } finally {
                        if (mounted) {
                          setState(() {
                            _isSaving = false;
                          });
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
