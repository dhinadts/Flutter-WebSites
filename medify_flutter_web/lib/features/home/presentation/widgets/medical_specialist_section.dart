import 'dart:async';

import 'package:flutter/material.dart';

class MedicalSpecialistSection extends StatefulWidget {
  const MedicalSpecialistSection({super.key});

  @override
  State<MedicalSpecialistSection> createState() =>
      _MedicalSpecialistSectionState();
}

class _MedicalSpecialistSectionState extends State<MedicalSpecialistSection> {
  final PageController _pageController = PageController();
  Timer? _timer;
  int _currentPage = 0;

  // Doctors data exactly matching your React structure
  final List<Map<String, dynamic>> doctorsData = [
    {
      'name': 'Dr. Lesley Hull',
      'specialization': 'Medicine',
      'image': 'assets/images/doctorImage1.png',
    },
    {
      'name': 'Dr. Ahmad Khan',
      'specialization': 'Neurologist',
      'image': 'assets/images/doctorImage2.png',
    },
    {
      'name': 'Dr. Heena Sachdeva',
      'specialization': 'Orthopadics',
      'image': 'assets/images/doctorImage3.png',
    },
    {
      'name': 'Dr. Ankur Sharma',
      'specialization': 'Orthopadics',
      'image': 'assets/images/doctorImage4.png',
    },
    {
      'name': 'Dr. Ahmad Stevens',
      'specialization': 'Neurologist',
      'image': 'assets/images/doctorImage5.png',
    },
  ];

  @override
  void initState() {
    super.initState();
    // Start auto-scroll every 1 second
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startAutoScroll();
    });
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_currentPage < doctorsData.length - 1) {
        _pageController.nextPage(
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      } else {
        // Loop back to first slide
        _pageController.animateToPage(
          0,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 80),
      color: Colors.white,
      child: Column(
        children: [
          // Header exactly as shown in the image
          const Text(
            'Our Medical Specialist',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1B3C74),
              height: 1.2,
            ),
          ),

          const SizedBox(height: 60),

          // Horizontal carousel with single image display
          SizedBox(
            height: 500,
            child: PageView.builder(
              controller: _pageController,
              itemCount: doctorsData.length,
              onPageChanged: (index) {
                setState(() {
                  _currentPage = index;
                });
              },
              physics: const BouncingScrollPhysics(),
              itemBuilder: (context, index) {
                return Center(
                  child: DoctorCard(
                    name: doctorsData[index]['name'],
                    specialization: doctorsData[index]['specialization'],
                    imagePath: doctorsData[index]['image'],
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 40),

          // Dots indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              doctorsData.length,
              (index) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 6),
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: index == _currentPage
                      ? const Color(0xFF2AA7FF)
                      : const Color(0xFFE0F2FE),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Doctor Card Widget matching your image design
class DoctorCard extends StatelessWidget {
  final String name;
  final String specialization;
  final String imagePath;

  const DoctorCard({
    super.key,
    required this.name,
    required this.specialization,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Circular gradient container
        Container(
          width: 340,
          height: 340,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF7DD3FC), Color(0xFF38BDF8)],
            ),
            boxShadow: [
              BoxShadow(
                color: Color(0x1A2AA7FF),
                blurRadius: 40,
                offset: Offset(0, 20),
              ),
            ],
          ),
          child: Center(
            child: Image.asset(
              imagePath,
              height: 300,
              width: 300,
              fit: BoxFit.contain,
            ),
          ),
        ),

        const SizedBox(height: 40),

        // Doctor name
        Text(
          name,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1B3C74),
            letterSpacing: 0.5,
          ),
        ),

        const SizedBox(height: 12),

        // Specialization
        Text(
          specialization,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w500,
            color: Color(0xFF2AA7FF),
            letterSpacing: 0.3,
          ),
        ),
      ],
    );
  }
}
