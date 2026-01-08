import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:medify_flutter_web/features/home/presentation/bloc/home_api_service/home_api_bloc.dart';
import 'package:medify_flutter_web/features/home/presentation/bloc/home_api_service/home_api_event.dart';
import 'package:medify_flutter_web/features/home/presentation/bloc/home_api_service/home_api_state.dart';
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
import '../bloc/login_service_bloc/home_bloc.dart';
import '../bloc/login_service_bloc/home_event.dart';
import '../bloc/login_service_bloc/home_state.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => HomeBloc()..add(CheckAuthStatus())),
        BlocProvider(create: (_) => HomeApiBloc()..add(LoadStatesEvent())),
      ],
      child: Scaffold(
        body: SingleChildScrollView(
          child: BlocBuilder<HomeApiBloc, HomeApiState>(
            builder: (context, apiState) {
              bool hasResults = false;
              List<dynamic> results = [];

              if (apiState is HomeApiLoaded && apiState.searchResults != null) {
                hasResults = true;
                results = apiState.searchResults!;
              }

              return SingleChildScrollView(
                child: Column(
                  children: [
                    const TopInfoBanner(),
                    const Navbar(),
                    // WRAP THE HERO + SEARCH SEPARATELY
                    Stack(
                      children: [
                        const HeroSection(),
                        Positioned(
                          bottom: 0,
                          left: MediaQuery.of(context).size.width * 0.1,
                          right: MediaQuery.of(context).size.width * 0.1,
                          child: const SearchCard(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 120),

                    if (hasResults) ...[
                      SearchResultsWidget(results),
                      const DownloadAppWidget(),
                      const FooterWidget(),
                    ] else ...[
                      const LookingForSection(),
                      const OffersSection(),
                      const SpecializationSection(),
                      const MedicalSpecialistSection(),
                      const PatientCaringSection(),
                      const BlogNewsSection(),
                      const OurFamiliesWidget(),
                      const FAQWidget(),
                      const DownloadAppWidget(),
                      const FooterWidget(),
                    ],
                  ],
                ),
              );
            },
          ),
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

              BlocBuilder<HomeBloc, HomeState>(
                builder: (context, state) {
                  if (state is HomeAuthenticated) {
                    return PopupMenuButton<String>(
                      icon: const Icon(Icons.account_circle, size: 30),
                      onSelected: (value) {
                        if (value == 'logout') {
                          context.read<HomeBloc>().add(SignOutEvent());
                        }
                      },
                      itemBuilder: (_) => [
                        PopupMenuItem(
                          enabled: false,
                          child: Text(state.email!),
                        ),
                        const PopupMenuDivider(),
                        const PopupMenuItem(
                          value: 'logout',
                          child: Text('Logout'),
                        ),
                      ],
                    );
                  }

                  return TextButton(
                    onPressed: () => context.go('/login'),
                    child: const Text('Login'),
                  );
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
    return Container(
      height: 480, // give enough height for overlap
      decoration: const BoxDecoration(color: Color(0xFFEAF4FF)),
      padding: const EdgeInsets.symmetric(horizontal: 80, vertical: 40),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Skip the travel! Find Online',
                  style: TextStyle(fontSize: 24, color: Color(0xFF1B3C74)),
                ),
                SizedBox(height: 10),
                Text(
                  'Medical Centers',
                  style: TextStyle(
                    fontSize: 44,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2AA7FF),
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  'Connect instantly with a 24x7 specialist or choose to\nvideo visit a particular doctor.',
                  style: TextStyle(fontSize: 16, color: Colors.black54),
                ),
              ],
            ),
          ),
          Expanded(
            child: Align(
              alignment: Alignment.centerRight,
              child: Image.asset('assets/images/heroImage.png', height: 350),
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
    return Center(
      child: Container(
        width: 1000,
        padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 25,
              offset: Offset(0, 10),
            ),
          ],
        ),
        child: BlocBuilder<HomeApiBloc, HomeApiState>(
          builder: (context, state) {
            List<DropdownMenuItem<String>> stateItems = [];
            List<DropdownMenuItem<String>> cityItems = [];

            String? selectedState;
            String? selectedCity;

            if (state is HomeApiLoaded) {
              selectedState = state.selectedState;
              selectedCity = state.selectedCity;

              stateItems = state.states
                  .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                  .toList();

              cityItems = state.cities
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList();
            }

            return Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedState,
                    decoration: const InputDecoration(
                      labelText: 'State',
                      prefixIcon: Icon(Icons.location_on),
                    ),
                    items: stateItems,
                    onChanged: (val) {
                      if (val != null) {
                        context.read<HomeApiBloc>().add(SelectStateEvent(val));
                      }
                    },
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedCity,
                    decoration: const InputDecoration(
                      labelText: 'City',
                      prefixIcon: Icon(Icons.location_city),
                    ),
                    items: cityItems,
                    onChanged: (val) {
                      if (val != null) {
                        context.read<HomeApiBloc>().add(SelectCityEvent(val));
                      }
                    },
                  ),
                ),
                const SizedBox(width: 20),
                SizedBox(
                  height: 56,
                  width: 160,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.search),
                    label: const Text('Search'),
                    onPressed: () {
                      context.read<HomeApiBloc>().add(SearchDataEvent());
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2AA7FF),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class SearchResultsWidget extends StatelessWidget {
  final List<dynamic> results;

  const SearchResultsWidget(this.results, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "${results.length} medical centers found",
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        ...results.map((item) {
          return Card(
            child: ListTile(
              leading: const Icon(Icons.local_hospital),
              title: Text(item["name"] ?? ""),
              subtitle: Text("${item["city"]}, ${item["state"]}"),
              trailing: ElevatedButton(
                onPressed: () {},
                child: const Text("Book"),
              ),
            ),
          );
        }).toList(),
      ],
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

              if (state is HomeApiLoading)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: CircularProgressIndicator(),
                ),

              if (state is HomeApiError)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    (state as HomeApiError).message,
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
