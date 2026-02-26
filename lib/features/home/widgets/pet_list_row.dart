import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/pet_avatar_chip.dart';
import '../../pet_profile/models/pet_model.dart';
import '../../core/theme/app_colors.dart';

class PetListRow extends StatelessWidget {
  final List<PetModel> pets;

  const PetListRow({
    Key? key,
    required this.pets,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: pets.length + 1,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, index) {
          if (index == pets.length) {
            return GestureDetector(
              onTap: () {
                context.push('/pet-onboarding/basic');
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: AppColors.lightGrey,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.primaryOrange,
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.add,
                      size: 32,
                      color: AppColors.primaryOrange,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Add Pet',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            );
          }

          final pet = pets[index];
          return PetAvatarChip(
            imageUrl: pet.photoUrl,
            name: pet.name,
            onTap: () {
              context.push('/pet/${pet.id}');
            },
          );
        },
      ),
    );
  }
}
