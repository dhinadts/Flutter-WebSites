import 'package:flutter/material.dart';

class BlogNewsSection extends StatelessWidget {
  const BlogNewsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 120),
      color: Colors.white,
      child: Column(
        children: [
          /// TITLE
          const Text(
            'Blog & News',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1B3C74),
            ),
          ),

          const SizedBox(height: 12),

          /// SUBTITLE
          const Text(
            'Read Our Latest News',
            style: TextStyle(fontSize: 16, color: Color(0xFF6B7280)),
          ),

          const SizedBox(height: 50),

          /// BLOG CARDS ROW
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Expanded(child: _BlogCard()),
              SizedBox(width: 24),
              Expanded(child: _BlogCard()),
              SizedBox(width: 24),
              Expanded(child: _BlogCard()),
            ],
          ),
        ],
      ),
    );
  }
}

/// BLOG CARD
class _BlogCard extends StatelessWidget {
  const _BlogCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// IMAGE
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(14)),
            child: Image.asset(
              'assets/images/detox.png',
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// TAG
                const Text(
                  'Medical | March 31, 2022',
                  style: TextStyle(fontSize: 12, color: Color(0xFF6B7280)),
                ),

                const SizedBox(height: 10),

                /// TITLE
                const Text(
                  '6 Tips To Protect Your Mental Health When You’re Sick',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    height: 1.4,
                    color: Color(0xFF1B3C74),
                  ),
                ),

                const SizedBox(height: 20),

                /// AUTHOR
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 16,
                      backgroundImage: AssetImage('assets/images/author.jpeg'),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'Rebecca Lee',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF1B3C74),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
