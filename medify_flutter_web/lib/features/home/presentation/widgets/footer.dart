// dashboard_widget.dart
import 'package:flutter/material.dart';

class FooterWidget extends StatelessWidget {
  const FooterWidget({super.key});

  static const Color primaryColor = Color(0xFF2AA7FF);
  static const Color textColor = Color(0xFF1B3C74);

  @override
  Widget build(BuildContext context) {
    // Footer links data
    final footerLinks = [
      [
        'About Us',
        'Our Pricing',
        'Our Gallery',
        'Appointment',
        'Privacy Policy',
      ],
      ['Services', 'Doctors', 'Appointments', 'Contact', 'FAQ'],
      [
        'Blog',
        'Careers',
        'Testimonials',
        'Privacy Policy',
        'Terms & Conditions',
      ],
    ];

    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.all(20),
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Footer Columns
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: footerLinks
                  .map((links) => _buildFooterColumn(links))
                  .toList(),
            ),
            const SizedBox(height: 20),

            // Copyright
            const Center(
              child: Text(
                'Copyright ©2023 Surya Nursing Home.com. All Rights Reserved',
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Footer column builder
  Widget _buildFooterColumn(List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items
          .map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Text(item, style: const TextStyle(color: textColor)),
            ),
          )
          .toList(),
    );
  }
}
