import 'package:flutter/material.dart';

class PatientCaringSection extends StatelessWidget {
  const PatientCaringSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 90, horizontal: 120),
      color: const Color(0xFFEAF6FF),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// LEFT → OVERLAPPED IMAGES
          Expanded(
            child: SizedBox(
              height: 420,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  /// Bottom Image (Full)
                  Positioned(
                    left: 0,
                    bottom: 0,
                    child: _imageCard(
                      'assets/images/pateint1.png',
                      300,
                    ),
                  ),

                  /// Top Image (75% overlap)
                  Positioned(
                    top: 0,
                    right: -40,
                    child: _imageCard(
                      'assets/images/pateint2.png',
                      240,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: 80),

          /// RIGHT → CONTENT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                /// FREE CONSULTATION
                _FreeConsultation(),

                SizedBox(height: 16),

                Text(
                  'HELPING PATIENTS FROM AROUND THE GLOBE!!',
                  style: TextStyle(
                    color: Color(0xFF2AA7FF),
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  ),
                ),

                SizedBox(height: 14),

                Text(
                  'Patient Caring',
                  style: TextStyle(
                    color: Color(0xFF1B3C74),
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 20),

                Text(
                  'Our goal is to deliver quality of care in a courteous, '
                  'respectful, and compassionate manner. We hope you will '
                  'allow us to care for you and strive to be the first and best '
                  'choice for healthcare.',
                  style: TextStyle(
                    fontSize: 16,
                    height: 1.6,
                    color: Color(0xFF6B7280),
                  ),
                ),

                SizedBox(height: 30),

                _CheckItem(text: 'Stay Updated About Your Health'),
                _CheckItem(text: 'Check Your Results Online'),
                _CheckItem(text: 'Manage Your Appointments'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// IMAGE CARD
  static Widget _imageCard(String path, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(image: AssetImage(path), fit: BoxFit.cover),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
    );
  }
}

/// FREE CONSULTATION BADGE
class _FreeConsultation extends StatelessWidget {
  const _FreeConsultation();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Icon(Icons.check_circle, color: Color(0xFF2AA7FF), size: 22),
        SizedBox(width: 8),
        Text(
          'Free Consultation',
          style: TextStyle(
            color: Color(0xFF2AA7FF),
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

/// CHECK ITEM
class _CheckItem extends StatelessWidget {
  final String text;

  const _CheckItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: const BoxDecoration(
              color: Color(0xFF2AA7FF),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, size: 16, color: Colors.white),
          ),
          const SizedBox(width: 14),
          Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              color: Color(0xFF1B3C74),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
