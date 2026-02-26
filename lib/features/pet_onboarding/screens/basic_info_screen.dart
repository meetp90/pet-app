import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/app_input_field.dart';
import '../../shared/widgets/progress_step_bar.dart';
import '../providers/pet_onboarding_provider.dart';

class BasicInfoScreen extends ConsumerStatefulWidget {
  const BasicInfoScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<BasicInfoScreen> createState() => _BasicInfoScreenState();
}

class _BasicInfoScreenState extends ConsumerState<BasicInfoScreen> {
  late TextEditingController _nameController;
  late TextEditingController _breedController;
  DateTime? _dateOfBirth;
  String? _selectedGender;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _breedController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _breedController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final formState = ref.watch(petOnboardingFormProvider);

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
            const ProgressStepBar(currentStep: 1, totalSteps: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Basic Information',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Tell us about your pet',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.mediumGrey,
                    ),
                  ),
                  const SizedBox(height: 32),
                  AppInputField(
                    label: 'Pet Name',
                    hint: 'Enter pet name',
                    controller: _nameController,
                    onChanged: (value) {
                      ref.read(petOnboardingFormProvider.notifier).updateName(value);
                    },
                  ),
                  const SizedBox(height: 16),
                  AppInputField(
                    label: 'Breed',
                    hint: 'Enter breed',
                    controller: _breedController,
                    onChanged: (value) {
                      ref.read(petOnboardingFormProvider.notifier).updateBreed(value);
                    },
                  ),
                  const SizedBox(height: 16),
                  // Date of Birth
                  GestureDetector(
                    onTap: () async {
                      final picked = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now(),
                      );
                      if (picked != null) {
                        setState(() {
                          _dateOfBirth = picked;
                        });
                        ref.read(petOnboardingFormProvider.notifier).updateDateOfBirth(picked);
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      decoration: BoxDecoration(
                        color: AppColors.lightGrey,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _dateOfBirth == null
                                ? 'Select date of birth'
                                : '${_dateOfBirth!.day}/${_dateOfBirth!.month}/${_dateOfBirth!.year}',
                            style: TextStyle(
                              fontSize: 14,
                              color: _dateOfBirth == null
                                  ? AppColors.mediumGrey
                                  : AppColors.black,
                            ),
                          ),
                          const Icon(
                            Icons.calendar_today,
                            color: AppColors.mediumGrey,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Gender Selection
                  const Text(
                    'Gender',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedGender = 'male';
                            });
                            ref.read(petOnboardingFormProvider.notifier).updateGender('male');
                          },
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: _selectedGender == 'male'
                                  ? AppColors.primaryOrange
                                  : AppColors.lightGrey,
                              borderRadius: BorderRadius.circular(12),
                              border: _selectedGender == 'male'
                                  ? null
                                  : Border.all(
                                      color: AppColors.grey,
                                      width: 1,
                                    ),
                            ),
                            child: Text(
                              'Male',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: _selectedGender == 'male'
                                    ? AppColors.white
                                    : AppColors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedGender = 'female';
                            });
                            ref.read(petOnboardingFormProvider.notifier).updateGender('female');
                          },
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: _selectedGender == 'female'
                                  ? AppColors.primaryOrange
                                  : AppColors.lightGrey,
                              borderRadius: BorderRadius.circular(12),
                              border: _selectedGender == 'female'
                                  ? null
                                  : Border.all(
                                      color: AppColors.grey,
                                      width: 1,
                                    ),
                            ),
                            child: Text(
                              'Female',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: _selectedGender == 'female'
                                    ? AppColors.white
                                    : AppColors.black,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  PrimaryButton(
                    label: 'Next',
                    onPressed: () {
                      ref.read(petOnboardingStepProvider.notifier).nextStep();
                      context.push('/pet-onboarding/size-select');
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
