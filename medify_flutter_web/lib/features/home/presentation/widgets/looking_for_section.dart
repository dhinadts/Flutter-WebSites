import 'package:flutter/material.dart';

class LookingForSection extends StatelessWidget {
  const LookingForSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ('Doctors', Icons.person_outline),
      ('Labs', Icons.local_hospital_outlined),
      ('Hospitals', Icons.apartment_outlined),
      ('Medical Store', Icons.medication_outlined),
      ('Ambulance', Icons.emergency_outlined),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: Column(
        children: [
          const Text(
            'You may be looking for',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1B3C74),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(30),
            margin: const EdgeInsets.symmetric(horizontal: 120),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: items.map((e) {
                final isSelected = e.$1 == 'Hospitals';
                return _LookingItem(
                  title: e.$1,
                  icon: e.$2,
                  selected: isSelected,
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _LookingItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool selected;

  const _LookingItem({
    required this.title,
    required this.icon,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,
      height: 120,
      decoration: BoxDecoration(
        color: selected ? const Color(0xFFEAF6FF) : const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: selected ? const Color(0xFF2AA7FF) : Colors.transparent,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 32, color: const Color(0xFF2AA7FF)),
          const SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: selected ? const Color(0xFF2AA7FF) : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
