import 'package:flutter/material.dart';

class SpecializationSection extends StatelessWidget {
  const SpecializationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      'Dentistry',
      'Primary Care',
      'Cardiology',
      'MRI Resonance',
      'Blood Test',
      'Piscologist',
      'Laboratory',
      'X-Ray',
    ];

    return Container(
      color: const Color(0xFFEAF4FF),
      padding: const EdgeInsets.symmetric(vertical: 60),
      child: Column(
        children: [
          const Text(
            'Find by specialisation',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1B3C74),
            ),
          ),
          const SizedBox(height: 40),
          GridView.builder(
            shrinkWrap: true,
            padding: const EdgeInsets.symmetric(horizontal: 120),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 30,
              crossAxisSpacing: 30,
              childAspectRatio: 200 / 140,
            ),
            itemCount: items.length,
            // spacing: 30,
            // runSpacing: 30,
            itemBuilder: (context, index) {
              final selected = items[index] == 'Cardiology';
              return _SpecCard(title: items[index], selected: selected);
            },
          ),
          const SizedBox(height: 40),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2AA7FF),
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text('View All'),
          ),
        ],
      ),
    );
  }
}

class _SpecCard extends StatelessWidget {
  final String title;
  final bool selected;

  const _SpecCard({required this.title, required this.selected});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 140,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: selected ? const Color(0xFF2AA7FF) : Colors.transparent,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.medical_services_outlined,
            size: 36,
            color: Color(0xFF2AA7FF),
          ),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
