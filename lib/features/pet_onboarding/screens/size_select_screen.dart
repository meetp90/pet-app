import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/primary_button.dart';
import '../../shared/widgets/progress_step_bar.dart';
import '../providers/pet_onboarding_provider.dart';

class SizeSelectScreen extends ConsumerStatefulWidget {
  const SizeSelectScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<SizeSelectScreen> createState() => _SizeSelectScreenState();
}

class _SizeSelectScreenState extends ConsumerState<SizeSelectScreen> {
  String? _selectedSize;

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
            const ProgressStepBar(currentStep: 2, totalSteps: 6),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Select Size',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'How big is your pet?',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.mediumGrey,
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Size cards
                  _buildSizeCard(
                    title: 'Small',
                    description: 'Up to 10 kg',
                    icon: Icons.pets,
                    isSelected: _selectedSize == 'small',
                    onTap: () {
                      setState(() {
                        _selectedSize = 'small';
                      });
                      ref.read(petOnboardingFormProvider.notifier).updateSize('small');
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildSizeCard(
                    title: 'Medium',
                    description: '10 - 25 kg',
                    icon: Icons.pets,
                    isSelected: _selectedSize == 'medium',
                    onTap: () {
                      setState(() {
                        _selectedSize = 'medium';
                      });
                      ref.read(petOnboardingFormProvider.notifier).updateSize('medium');
                    },
                  ),
                  const SizedBox(height: 16),
                  _buildSizeCard(
                    title: 'Large',
                    description: 'Above 25 kg',
                    icon: Icons.pets,
                    isSelected: _selectedSize == 'large',
                    onTap: () {
                      setState(() {
                        _selectedSize = 'large';
                      });
                      ref.read(petOnboardingFormProvider.notifier).updateSize('large');
                    },
                  ),
                  const SizedBox(height: 32),
                  PrimaryButton(
                    label: 'Next',
                    isEnabled: _selectedSize != null,
                    onPressed: () {
                      ref.read(petOnboardingStepProvider.notifier).nextStep();
                      context.push('/pet-onboarding/weight');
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

  Widget _buildSizeCard({
    required String title,
    required String description,
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryOrange : AppColors.white,
          borderRadius: BorderRadius.circular(16),
          border: isSelected
              ? null
              : Border.all(
                  color: AppColors.grey,
                  width: 1,
                ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 40,
              color: isSelected ? AppColors.white : AppColors.primaryOrange,
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? AppColors.white : AppColors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: isSelected
                        ? AppColors.offWhite
                        : AppColors.mediumGrey,
                  ),
                ),
              ],
            ),
            const Spacer(),
            if (isSelected)
              const Icon(
                Icons.check_circle,
                color: AppColors.white,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }
}
