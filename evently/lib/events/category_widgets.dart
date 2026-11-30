import 'package:flutter/material.dart';

/// Put these images in lib/Assets/images/ (the app works without them,
/// it just shows the category name instead).
String categoryImage(String category) {
  switch (category.toLowerCase().trim()) {
    case 'book club':
    case 'bookclub':
      return 'lib/Assets/images/bookclub.png';
    case 'sport':
      return 'lib/Assets/images/sport.png';
    case 'birthday':
      return 'lib/Assets/images/birthday.png';
    case 'meeting':
      return 'lib/Assets/images/meeting.png';
    case 'exhibition':
    case 'exh':
      return 'lib/Assets/images/exh.png';
    case 'being creative':
    case 'creative':
      return 'lib/Assets/images/being-creative.png';
    case 'hot trending':
    case 'trending':
      return 'lib/Assets/images/hot-trending.png';
    case 'manager desk':
      return 'lib/Assets/images/manager-desk.png';
    case 'social media':
      return 'lib/Assets/images/social-media.png';
    default:
      return 'lib/Assets/images/Logo.png';
  }
}

IconData categoryIcon(String category) {
  switch (category) {
    case 'Sport':
      return Icons.directions_bike;
    case 'Birthday':
      return Icons.cake_outlined;
    case 'Book club':
      return Icons.menu_book_outlined;
    case 'Meeting':
      return Icons.business_center_outlined;
    case 'Exhibition':
      return Icons.art_track_outlined;
    default:
      return Icons.apps;
  }
}

class CategoryImage extends StatelessWidget {
  final String category;
  final double height;

  const CategoryImage({super.key, required this.category, this.height = 150});

  @override
  Widget build(BuildContext context) {
    final main = Theme.of(context).primaryColor;
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: height,
        width: double.infinity,
        color: Theme.of(context).colorScheme.surface,
        child: Image.asset(
          categoryImage(category),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stack) => Center(
            child: Text(
              category,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w800,
                color: main,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const CategoryChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final main = Theme.of(context).primaryColor;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        avatar: Icon(
          categoryIcon(label),
          size: 18,
          color: selected ? Colors.white : main,
        ),
        label: Text(label),
        labelStyle: TextStyle(color: selected ? Colors.white : main),
        selected: selected,
        selectedColor: main,
        showCheckmark: false,
        onSelected: (_) => onTap(),
      ),
    );
  }
}
