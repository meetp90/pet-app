import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/primary_button.dart';
import '../../shared/widgets/progress_step_bar.dart';
import '../providers/pet_onboarding_provider.dart';

class WeightSliderScreen extends ConsumerStatefulWidget {
  const WeightSliderScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<WeightSliderScreen> createState() => _WeightSliderScreenState();
}

class _WeightSliderScreenState extends ConsumerState<WeightSliderScreen> {
  double _weight = 5.0;
  String _unit = 'kg';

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
            const ProgressStepBar(currentStep: 3, totalSteps: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Weight',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'How much does your pet weigh?',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.mediumGrey,
                    ),
                  ),
                  const SizedBox(height: 48),
                  // Weight Display
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppColors.lightGrey,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Text(
                            '${_weight.toStringAsFixed(1)}',
                            style: const TextStyle(
                              fontSize: 56,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryOrange,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _unit,
                            style: const TextStyle(
                              fontSize: 18,
                              color: AppColors.mediumGrey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),
                  // Slider
                  Slider(
                    value: _weight,
                    min: 0.5,
                    max: 100,
                    divisions: 199,
                    label: '${_weight.toStringAsFixed(1)} $_unit',
                    activeColor: AppColors.primaryOrange,
                    inactiveColor: AppColors.grey,
                    onChanged: (value) {
                      setState(() {
                        _weight = value;
                      });
                      ref.read(petOnboardingFormProvider.notifier).updateWeight(value);
                    },
                  ),
                  const SizedBox(height: 32),
                  // Unit Toggle
                  const Text(
                    'Unit',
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
                              _unit = 'kg';
                            });
                            ref.read(petOnboardingFormProvider.notifier).updateWeightUnit('kg');
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: _unit == 'kg'
                                  ? AppColors.primaryOrange
                                  : AppColors.lightGrey,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'kg',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: _unit == 'kg'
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
                              _unit = 'lbs';
                            });
                            ref.read(petOnboardingFormProvider.notifier).updateWeightUnit('lbs');
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: _unit == 'lbs'
                                  ? AppColors.primaryOrange
                                  : AppColors.lightGrey,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'lbs',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: _unit == 'lbs'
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
                      context.push('/pet-onboarding/health');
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
