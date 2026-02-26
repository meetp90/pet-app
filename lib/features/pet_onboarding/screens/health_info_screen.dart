import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:file_picker/file_picker.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/primary_button.dart';
import '../../shared/widgets/progress_step_bar.dart';
import '../providers/pet_onboarding_provider.dart';

class HealthInfoScreen extends ConsumerStatefulWidget {
  const HealthInfoScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<HealthInfoScreen> createState() => _HealthInfoScreenState();
}

class _HealthInfoScreenState extends ConsumerState<HealthInfoScreen> {
  bool _hasVaccinations = false;
  List<String> _selectedAllergies = [];
  late TextEditingController _medicalConditionController;
  String? _vaccinationCardPath;

  final List<String> _allergiesList = [
    'Chicken',
    'Beef',
    'Dairy',
    'Wheat',
    'Corn',
    'Soy',
  ];

  @override
  void initState() {
    super.initState();
    _medicalConditionController = TextEditingController();
  }

  @override
  void dispose() {
    _medicalConditionController.dispose();
    super.dispose();
  }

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
            const ProgressStepBar(currentStep: 4, totalSteps: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Health Info',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Help us keep your pet healthy',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.mediumGrey,
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Vaccinations
                  const Text(
                    'Vaccinations',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  CheckboxListTile(
                    value: _hasVaccinations,
                    onChanged: (value) {
                      setState(() {
                        _hasVaccinations = value ?? false;
                      });
                      ref.read(petOnboardingFormProvider.notifier).updateHasVaccinations(value ?? false);
                    },
                    title: const Text('Pet is up-to-date with vaccinations'),
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                  ),
                  const SizedBox(height: 12),
                  // Upload vaccination card
                  GestureDetector(
                    onTap: () async {
                      final result = await FilePicker.platform.pickFiles(
                        type: FileType.custom,
                        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
                      );
                      if (result != null) {
                        setState(() {
                          _vaccinationCardPath = result.files.single.path;
                        });
                        ref.read(petOnboardingFormProvider.notifier).updateVaccinationCardPath(result.files.single.path);
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.lightGrey,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.grey,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.upload_file,
                            color: AppColors.mediumGrey,
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _vaccinationCardPath == null
                                    ? 'Upload Vaccination Card'
                                    : 'File uploaded',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                'PDF, JPG, or PNG',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.mediumGrey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  // Allergies
                  const Text(
                    'Allergies',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _allergiesList.map((allergy) {
                      final isSelected = _selectedAllergies.contains(allergy);
                      return FilterChip(
                        label: Text(allergy),
                        selected: isSelected,
                        onSelected: (value) {
                          setState(() {
                            if (value) {
                              _selectedAllergies.add(allergy);
                            } else {
                              _selectedAllergies.remove(allergy);
                            }
                          });
                          ref.read(petOnboardingFormProvider.notifier).updateAllergies(_selectedAllergies);
                        },
                        backgroundColor: AppColors.lightGrey,
                        selectedColor: AppColors.primaryOrange.withOpacity(0.3),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  // Medical Condition
                  const Text(
                    'Medical Condition (Optional)',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _medicalConditionController,
                    decoration: InputDecoration(
                      hintText: 'e.g., Diabetes, Arthritis',
                      filled: true,
                      fillColor: AppColors.lightGrey,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                    maxLines: 3,
                    onChanged: (value) {
                      ref.read(petOnboardingFormProvider.notifier).updateMedicalCondition(value.isEmpty ? null : value);
                    },
                  ),
                  const SizedBox(height: 32),
                  PrimaryButton(
                    label: 'Next',
                    onPressed: () {
                      ref.read(petOnboardingStepProvider.notifier).nextStep();
                      context.push('/pet-onboarding/personality');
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
