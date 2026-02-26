import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/primary_button.dart';
import '../../shared/widgets/progress_step_bar.dart';
import '../providers/pet_onboarding_provider.dart';

class PersonalityScreen extends ConsumerStatefulWidget {
  const PersonalityScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<PersonalityScreen> createState() => _PersonalityScreenState();
}

class _PersonalityScreenState extends ConsumerState<PersonalityScreen> {
  List<String> _selectedPersonalities = [];

  final List<String> _personalitiesList = [
    'Playful',
    'Calm',
    'Energetic',
    'Friendly',
    'Independent',
    'Loyal',
    'Lazy',
    'Adventurous',
    'Shy',
    'Confident',
    'Cuddly',
    'Mischievous',
    'Smart',
    'Gentle',
  ];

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
            const ProgressStepBar(currentStep: 5, totalSteps: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Personality Traits',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Select traits that describe your pet',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.mediumGrey,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _personalitiesList.map((trait) {
                      final isSelected = _selectedPersonalities.contains(trait);
                      return FilterChip(
                        label: Text(trait),
                        selected: isSelected,
                        onSelected: (value) {
                          setState(() {
                            if (value) {
                              _selectedPersonalities.add(trait);
                            } else {
                              _selectedPersonalities.remove(trait);
                            }
                          });
                          ref.read(petOnboardingFormProvider.notifier).updatePersonalities(_selectedPersonalities);
                        },
                        backgroundColor: AppColors.lightGrey,
                        selectedColor: AppColors.primaryOrange.withOpacity(0.3),
                        side: BorderSide(
                          color: isSelected ? AppColors.primaryOrange : AppColors.grey,
                          width: isSelected ? 2 : 1,
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    '${_selectedPersonalities.length} selected',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.mediumGrey,
                    ),
                  ),
                  const SizedBox(height: 32),
                  PrimaryButton(
                    label: 'Next',
                    isEnabled: _selectedPersonalities.isNotEmpty,
                    onPressed: () {
                      ref.read(petOnboardingStepProvider.notifier).nextStep();
                      context.push('/pet-onboarding/done');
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
