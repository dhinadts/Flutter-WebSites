import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:medify_flutter_web/features/home/presentation/widgets/blog_news_widget.dart';
import 'package:medify_flutter_web/features/home/presentation/widgets/download_app_widget.dart';
import 'package:medify_flutter_web/features/home/presentation/widgets/faq_widget.dart';
import 'package:medify_flutter_web/features/home/presentation/widgets/footer.dart';
import 'package:medify_flutter_web/features/home/presentation/widgets/looking_for_section.dart';
import 'package:medify_flutter_web/features/home/presentation/widgets/medical_specialist_section.dart';
import 'package:medify_flutter_web/features/home/presentation/widgets/offers_section.dart';
import 'package:medify_flutter_web/features/home/presentation/widgets/our_families_widget.dart';
import 'package:medify_flutter_web/features/home/presentation/widgets/patient_caring_widget.dart';
import 'package:medify_flutter_web/features/home/presentation/widgets/specialties_section.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF4FF),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            TopInfoBanner(),
            Navbar(),
            HeroSection(),
            SearchCard(),
            LookingForSection(),
            OffersSection(),
            SpecializationSection(),
            MedicalSpecialistSection(),
            PatientCaringSection(),
            BlogNewsSection(),
            OurFamiliesWidget(),
            FAQWidget(),
            DownloadAppWidget(),
            FooterWidget(),
          ],
        ),
      ),
    );
  }
}

class TopInfoBanner extends StatelessWidget {
  const TopInfoBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: double.infinity,
      color: const Color(0xFF2AA7FF),
      alignment: Alignment.center,
      child: const Text(
        'The health and well-being of our patients and their health care team will always be our priority',
        style: TextStyle(color: Colors.white, fontSize: 13),
      ),
    );
  }
}

class Navbar extends StatelessWidget {
  const Navbar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 80),
      color: const Color(0xFFEAF4FF),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: const [
              Icon(Icons.verified, color: Color(0xFF2AA7FF)),
              SizedBox(width: 8),
              Text(
                'Medify',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2AA7FF),
                ),
              ),
            ],
          ),
          Row(
            children: [
              const NavItem('Find Doctors'),
              const NavItem('Hospitals'),
              const NavItem('Medicines'),
              const NavItem('Surgeries'),
              const NavItem('Software For Provider'),
              const NavItem('Facilities'),
              const SizedBox(width: 20),
              BlueButton(
                'My Bookings',
                onPressed: () {
                  // navigate to bookings
                },
              ),

              const SizedBox(width: 12),

              BlueButton(
                'Login/SignUp',
                onPressed: () {
                  showAuthDialog(context);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  void showAuthDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) => const Dialog(
        insetPadding: EdgeInsets.all(16),
        child: SizedBox(width: 420, child: AuthDialog()),
      ),
    );
  }
}

class NavItem extends StatelessWidget {
  final String title;
  const NavItem(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(title, style: const TextStyle(fontSize: 14)),
    );
  }
}

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 40),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          /// LEFT TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Skip the travel! Find Online',
                  style: TextStyle(fontSize: 24, color: Color(0xFF1B3C74)),
                ),
                const SizedBox(height: 10),
                RichText(
                  text: const TextSpan(
                    text: 'Medical ',
                    style: TextStyle(
                      fontSize: 44,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                    children: [
                      TextSpan(
                        text: 'Centers',
                        style: TextStyle(color: Color(0xFF2AA7FF)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Connect instantly with a 24x7 specialist or choose to\nvideo visit a particular doctor.',
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
                const SizedBox(height: 24),
                const BlueButton('Find Centers'),
              ],
            ),
          ),

          /// RIGHT IMAGES
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset('assets/images/heroImage.png', height: 360),
                  ],
                ),

                /// Floating badge
                Positioned(
                  bottom: 40,
                  right: 80,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 10),
                      ],
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          'assets/images/blueTick.svg',
                          height: 24,
                        ),
                        const SizedBox(width: 8),
                        const Text('Regular Checkup'),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SearchCard extends StatelessWidget {
  const SearchCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: const Offset(0, -30),
      child: Container(
        width: 1000,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 20)],
        ),
        child: Row(
          children: [
            _input('state'),
            const SizedBox(width: 20),
            _input('city'),
            const SizedBox(width: 20),
            SizedBox(
              height: 56,
              width: 160,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.search),
                label: const Text('Search'),
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2AA7FF),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _input(String hint) {
    return Expanded(
      child: TextField(
        decoration: InputDecoration(
          hintText: hint,
          prefixIcon: const Icon(Icons.location_on_outlined),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }
}

class BlueButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const BlueButton(this.text, {super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF2AA7FF),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      child: Text(text),
    );
  }
}

class AuthDialog extends StatefulWidget {
  const AuthDialog({super.key});

  @override
  State<AuthDialog> createState() => _AuthDialogState();
}

class _AuthDialogState extends State<AuthDialog> {
  bool isPhoneLogin = false;

  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final otpCtrl = TextEditingController();

  String? verificationId;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state is HomeAuthenticated) {
            Navigator.pop(context); // close dialog
          }
          /* if (state is OtpSentState) {
            verificationId = state.verificationId;
          } */
        },
        builder: (context, state) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isPhoneLogin ? 'Phone Login' : 'Email Login',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),

              if (!isPhoneLogin) ..._emailFields(context),
              if (isPhoneLogin) ..._phoneFields(context),

              if (state is HomeLoading)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: CircularProgressIndicator(),
                ),

              if (state is HomeError)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    state.message,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),

              const SizedBox(height: 16),

              TextButton(
                onPressed: () {
                  setState(() => isPhoneLogin = !isPhoneLogin);
                },
                child: Text(
                  isPhoneLogin ? 'Use Email & Password' : 'Use Phone Number',
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // ---------------- EMAIL ----------------

  List<Widget> _emailFields(BuildContext context) {
    return [
      TextField(
        controller: emailCtrl,
        decoration: const InputDecoration(labelText: 'Email'),
      ),
      const SizedBox(height: 12),
      TextField(
        controller: passwordCtrl,
        obscureText: true,
        decoration: const InputDecoration(labelText: 'Password'),
      ),
      const SizedBox(height: 20),
      BlueButton(
        'Login / Sign Up',
        onPressed: () {
          context.read<HomeBloc>().add(
            EmailLoginEvent(
              email: emailCtrl.text.trim(),
              password: passwordCtrl.text.trim(),
            ),
          );
        },
      ),
    ];
  }

  // ---------------- PHONE OTP ----------------

  List<Widget> _phoneFields(BuildContext context) {
    return [
      TextField(
        controller: phoneCtrl,
        decoration: const InputDecoration(labelText: 'Phone (+91XXXXXXXXXX)'),
      ),
      const SizedBox(height: 12),

      if (verificationId != null)
        TextField(
          controller: otpCtrl,
          decoration: const InputDecoration(labelText: 'OTP'),
        ),

      const SizedBox(height: 20),

      BlueButton(
        verificationId == null ? 'Send OTP' : 'Verify OTP',
        onPressed: () {
          if (verificationId == null) {
            context.read<HomeBloc>().add(
              PhoneLoginEvent(phoneNumber: phoneCtrl.text.trim()),
            );
          } else {
            context.read<HomeBloc>().add(
              VerifyOtpEvent(
                // verificationId: verificationId!,
                smsCode: otpCtrl.text.trim(),
              ),
            );
          }
        },
      ),
    ];
  }
}
