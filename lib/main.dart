import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'config/supabase_config.dart';
import '../services/waitlist_service.dart';

// ── GLOBAL KEY FOR SCROLLING ──────────────────────────────────────────────────
final GlobalKey _waitlistKey = GlobalKey();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await dotenv.load(fileName: ".env");
    await SupabaseConfig.initialize();
  } catch (e) {
    debugPrint("Initialization error: $e");
  }
  runApp(const GymLandingPage());
}

class GymLandingPage extends StatelessWidget {
  const GymLandingPage({super.key});

  void _scrollToWaitlist() {
    Scrollable.ensureVisible(
      _waitlistKey.currentContext!,
      duration: const Duration(seconds: 1),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F1115),
        fontFamily: 'sans-serif',
      ),
      home: Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              HeroSection(onJoinPressed: _scrollToWaitlist),
              const FeaturesSection(),
              WaitlistSection(key: _waitlistKey),
              const FooterWave(),
            ],
          ),
        ),
      ),
    );
  }
}

// ── HERO SECTION ──────────────────────────────────────────────────────────────
class HeroSection extends StatefulWidget {
  final VoidCallback onJoinPressed;
  const HeroSection({super.key, required this.onJoinPressed});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  bool _showHeading = false;
  bool _showSubheading = false;
  bool _drawLine = false;

  @override
  void initState() {
    super.initState();
    _startStaggeredAnimation();
  }

  void _startStaggeredAnimation() async {
    await Future.delayed(const Duration(milliseconds: 400));
    if (mounted) setState(() => _showHeading = true);
    await Future.delayed(const Duration(milliseconds: 400));
    if (mounted) setState(() => _showSubheading = true);
    await Future.delayed(const Duration(milliseconds: 700));
    if (mounted) setState(() => _drawLine = true);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 700,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/gym5.jpg'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 50.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedOpacity(
              duration: const Duration(milliseconds: 800),
              opacity: _showHeading ? 1.0 : 0.0,
              child: const Text(
                "Transform Your\nFitness Journey",
                style: TextStyle(color: Colors.white, fontSize: 56, fontWeight: FontWeight.bold, height: 1.1),
              ),
            ),
            const SizedBox(height: 15),
            AnimatedContainer(
              duration: const Duration(milliseconds: 1500),
              curve: Curves.easeInOutQuart,
              height: 3,
              width: _drawLine ? 300 : 0,
              color: const Color(0xFF3B82F6), // BLUE THEME
            ),
            const SizedBox(height: 25),
            AnimatedOpacity(
              duration: const Duration(milliseconds: 800),
              opacity: _showSubheading ? 1.0 : 0.0,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "The ultimate platform to manage your\ngym experience and reach your goals.",
                    style: TextStyle(color: Colors.white70, fontSize: 20),
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: widget.onJoinPressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF3B82F6), // BLUE THEME
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 45, vertical: 22),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      shadowColor: const Color(0xFF3B82F6).withOpacity(0.5),
                      elevation: 15,
                    ),
                    child: const Text("Join Waitlist", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── FEATURES SECTION ──────────────────────────────────────────────────────────
class FeaturesSection extends StatelessWidget {
  const FeaturesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topCenter,
      children: [
        Column(
          children: [
            Container(
              height: 250,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                ),
              ),
            ),
            Container(height: 150, color: const Color(0xFF0F1115)),
          ],
        ),
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 60.0, horizontal: 50),
              child: Row(
                children: const [
                  Expanded(child: Divider(color: Colors.white12, thickness: 1)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Text(
                      "Premium Features",
                      style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(child: Divider(color: Colors.white12, thickness: 1)),
                ],
              ),
            ),
            Wrap(
              spacing: 30,
              runSpacing: 30,
              alignment: WrapAlignment.center,
              children: const [
                FeatureCard(
                  title: "Find Nearby Gyms",
                  subtitle: "Locate the best gyms near you with ease.",
                  imagePath: "assets/images/maps.webp",
                ),
                FeatureCard(
                  title: "Track Your Diet",
                  subtitle: "Monitor your nutrition and achieve your goals.",
                  imagePath: "assets/images/diet99.png",
                ),
                FeatureCard(
                  title: "Personalized Workouts",
                  subtitle: "Get custom workout plans tailored for you.",
                  imagePath: "assets/images/work.png",
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

class FeatureCard extends StatefulWidget {
  final String title, subtitle, imagePath;
  const FeatureCard({super.key, required this.title, required this.subtitle, required this.imagePath});
  @override
  State<FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<FeatureCard> {
  bool _isHovered = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 320,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: const Color(0xFF1E2228),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: _isHovered ? const Color(0xFF3B82F6) : Colors.white10),
        ),
        transform: Matrix4.translationValues(0, _isHovered ? -10 : 0, 0),
        child: Column(
          children: [
            Text(widget.title, textAlign: TextAlign.center, style: TextStyle(color: _isHovered ? const Color(0xFF60A5FA) : Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 25),
            Image.asset(widget.imagePath, height: 120, fit: BoxFit.contain),
            const SizedBox(height: 25),
            Text(widget.subtitle, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white60, fontSize: 15, height: 1.5)),
          ],
        ),
      ),
    );
  }
}

// ── WAITLIST SECTION ──────────────────────────────────────────────────────────
class WaitlistSection extends StatefulWidget {
  const WaitlistSection({super.key});
  @override
  State<WaitlistSection> createState() => _WaitlistSectionState();
}

class _WaitlistSectionState extends State<WaitlistSection> with SingleTickerProviderStateMixin {
  final TextEditingController _emailController = TextEditingController();
  final WaitlistService _waitlistService = WaitlistService();
  bool _hasError = false, _showSuccess = false, _isLoading = false;
  String _statusMessage = '';
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation, _checkAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(duration: const Duration(milliseconds: 800), vsync: this);

    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 0.0, end: 1.2).chain(CurveTween(curve: Curves.easeOut)), weight: 50),
      TweenSequenceItem(tween: Tween<double>(begin: 1.2, end: 1.0).chain(CurveTween(curve: Curves.easeInOut)), weight: 50),
    ]).animate(_animationController);

    // FIX: Adjusted Interval to ensure the tick animation finishes completely
    _checkAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.2, 1.0, curve: Curves.easeInOut)
      )
    );
  }

  void _startClearTimer() {
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() { _hasError = false; _showSuccess = false; _statusMessage = ''; });
        _animationController.reset();
      }
    });
  }

  Future<void> _handleSubmit() async {
    final email = _emailController.text.trim();
    if (email.isEmpty || !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      setState(() { _hasError = true; _statusMessage = 'Please enter a valid email'; });
      _startClearTimer();
      return;
    }

    setState(() => _isLoading = true);
    final result = await _waitlistService.addToWaitlist(email);

    if (mounted) {
      setState(() {
        _isLoading = false;
        _statusMessage = result['message'];
        if (result['success']) {
          _showSuccess = true;
          _hasError = false;
          _emailController.clear();
          _animationController.forward(from: 0.0);
        } else {
          _hasError = true;
        }
      });
      _startClearTimer();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 100, horizontal: 24),
      color: const Color(0xFF0F1115),
      child: Column(
        children: [
          const Text("Get Early Access", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 8),
          const Text("Join the waitlist and be first to know", style: TextStyle(fontSize: 16, color: Colors.white54, letterSpacing: 1.2)),
          const SizedBox(height: 50),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF1E2228),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _hasError ? Colors.redAccent : Colors.white10),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: TextField(
                        controller: _emailController,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(hintText: "email@example.com", hintStyle: TextStyle(color: Colors.white24), border: InputBorder.none),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(6.0),
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _handleSubmit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF3B82F6), // BLUE THEME
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: _isLoading
                        ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                        : const Text("Join Now", style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 25),
          if (_hasError) Text(_statusMessage, style: const TextStyle(color: Colors.redAccent)),
          if (_showSuccess) Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ScaleTransition(
                scale: _scaleAnimation,
                child: Container(
                  width: 32, height: 32,
                  decoration: const BoxDecoration(color: Color(0xFF10B981), shape: BoxShape.circle),
                  child: AnimatedBuilder(
                    animation: _checkAnimation,
                    builder: (context, child) => CustomPaint(painter: CheckMarkPainter(_checkAnimation.value)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(_statusMessage, style: const TextStyle(color: Color(0xFF34D399), fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}

// ── UTILS & FOOTER ────────────────────────────────────────────────────────────
class CheckMarkPainter extends CustomPainter {
  final double progress;
  CheckMarkPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 3.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    // Proportional coordinates
    final start = Offset(size.width * 0.28, size.height * 0.52);
    final mid = Offset(size.width * 0.46, size.height * 0.70);
    final end = Offset(size.width * 0.72, size.height * 0.32);

    if (progress > 0) {
      if (progress < 0.5) {
        final t = progress * 2;
        path.moveTo(start.dx, start.dy);
        path.lineTo(start.dx + (mid.dx - start.dx) * t, start.dy + (mid.dy - start.dy) * t);
      } else {
        path.moveTo(start.dx, start.dy);
        path.lineTo(mid.dx, mid.dy);
        final t = (progress - 0.5) * 2;
        path.lineTo(mid.dx + (end.dx - mid.dx) * t, mid.dy + (end.dy - mid.dy) * t);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CheckMarkPainter old) => old.progress != progress;
}

class FooterWave extends StatelessWidget {
  const FooterWave({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150, width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0F1115), Color(0xFF0D203A)],
          begin: Alignment.topCenter, end: Alignment.bottomCenter
        )
      ),
      child: const Center(child: Text("© 2026 Fitness OS. All rights reserved.", style: TextStyle(color: Colors.white24))),
    );
  }
}
