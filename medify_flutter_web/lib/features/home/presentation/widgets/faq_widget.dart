import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FAQWidget extends StatelessWidget {
  const FAQWidget({super.key});

  static const List<String> _faqData = [
    'Why choose our medical for your family?',
    'Why we are different from others?',
    'Trusted & experience senior care & love',
    'How to get appointment for emergency',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 48),
      color: Colors.white,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              /// Super text
              const Text(
                'Get Your Answer',
                style: TextStyle(
                  color: Color(0xFF2AA7FF),
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 8),

              /// Header
              const Text(
                'Frequently Asked Questions',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B3C74),
                ),
              ),
              const SizedBox(height: 40),

              /// Lower body
              LayoutBuilder(
                builder: (context, constraints) {
                  final isMobile = constraints.maxWidth < 900;

                  return Flex(
                    direction: isMobile ? Axis.vertical : Axis.horizontal,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      /// LEFT IMAGE SECTION
                      Expanded(child: _FAQImage()),
                      if (!isMobile) const SizedBox(width: 40),
                      if (isMobile) const SizedBox(height: 40),

                      /// RIGHT QUESTIONS
                      Expanded(
                        child: Column(
                          children: _faqData
                              .map((q) => _FAQQuestion(text: q))
                              .toList(),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FAQImage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 500,
        height: 500,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            /// Main Image
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 10),
                image: const DecorationImage(
                  image: AssetImage('assets/images/faq.png'),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            /// Heart Icon (Right Center)
            Positioned(
              right: -40,
              top: 250 - 32,
              child: _ShadowCircle(
                child: SvgPicture.asset(
                  'assets/images/faqHeart.svg',
                  width: 32,
                ),
              ),
            ),

            /// Happy Patients Button (Left Bottom)
            Positioned(
              left: -40,
              bottom: 60,
              child: _ShadowCircle(
                radius: 40,
                child: Row(
                  children: [
                    SvgPicture.asset('assets/images/smiley.svg', width: 20),
                    const SizedBox(width: 8),
                    const Text(
                      '84k+ Happy Patients',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1B3C74),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ShadowCircle extends StatelessWidget {
  final Widget child;
  final double radius;

  const _ShadowCircle({required this.child, this.radius = 50});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            blurRadius: 25,
            color: Colors.black.withOpacity(0.06),
            offset: const Offset(0, 15),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _FAQQuestion extends StatelessWidget {
  final String text;

  const _FAQQuestion({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      width: 464,
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF1B3C74),
              ),
            ),
          ),
          SvgPicture.asset('assets/images/plus.svg', width: 20),
        ],
      ),
    );
  }
}
