import 'package:flutter/material.dart';

class OurFamiliesWidget extends StatelessWidget {
  const OurFamiliesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 24),
      color: const Color(0xFFF8FBFF),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// LEFT CONTENT
              Expanded(
                flex: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'CARING FOR THE HEALTH OF YOU AND YOUR FAMILY.',
                      style: TextStyle(
                        color: Color(0xFF2AA7FF),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1,
                      ),
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Our Families',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1B3C74),
                      ),
                    ),
                    SizedBox(height: 16),
                    SizedBox(
                      width: 480,
                      child: Text(
                        'We will work with you to develop individualised care plans, including management of chronic diseases. If we cannot assist, we can provide referrals or advice about the type of practitioner you require. We treat all enquiries sensitively and in the strictest confidence.',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF77829D),
                          height: 1.6,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 40),

              /// RIGHT STATS
              Expanded(
                flex: 4,
                child: Wrap(
                  spacing: 40,
                  runSpacing: 40,
                  children: const [
                    _StatItem(value: '5000+', label: 'Happy Patients'),
                    _StatItem(value: '1000+', label: 'Laboratories'),
                    _StatItem(value: '200+', label: 'Hospitals'),
                    _StatItem(value: '700+', label: 'Expert Doctors'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class _StatItem extends StatelessWidget {
  final String value;
  final String label;

  const _StatItem({
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1B3C74),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF77829D),
            ),
          ),
        ],
      ),
    );
  }
}
