import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'logic/countdown_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CountdownProvider(),
      child: const ValueCountdownApp(),
    ),
  );
}

class ValueCountdownApp extends StatelessWidget {
  const ValueCountdownApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Success Countdown',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00D2FF),
          brightness: Brightness.dark,
        ),
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const List<String> quotes = [
    "Your time is precious. Spend it on what matters.",
    "Every second is an investment in your future.",
    "The way you spend your time defines who you are.",
    "Small steps every day lead to big results.",
    "Don't wait for the right time. Create it.",
    "Value the process as much as the result.",
    "Your potential is endless. Keep going.",
  ];

  @override
  Widget build(BuildContext context) {
    final quoteIndex = DateTime.now().day % quotes.length;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1E),
      body: Stack(
        children: [
          _buildBackground(),
          SafeArea(
            child: Consumer<CountdownProvider>(
              builder: (context, provider, _) {
                final currencyFormat = NumberFormat.currency(
                  symbol: '₹',
                  decimalDigits: 2,
                  locale: 'en_IN',
                );

                return CustomScrollView(
                  physics: const BouncingScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildTopHeader(quotes[quoteIndex]),
                            const SizedBox(height: 48),
                            _buildTimeOverview(provider),
                            const SizedBox(height: 48),
                            _buildSectionTitle('VALUE TRACKER'),
                            const SizedBox(height: 16),
                            _buildValueList(provider, currencyFormat),
                            const SizedBox(height: 32),
                            _buildProgressSection(provider),
                            const SizedBox(height: 40),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBackground() {
    return Positioned.fill(
      child: Container(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0.8, -0.6),
            radius: 1.5,
            colors: [Color(0xFF1A1F3C), Color(0xFF0A0F1E)],
          ),
        ),
      ),
    );
  }

  Widget _buildTopHeader(String quote) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'The Path to June 1',
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF00D2FF),
                    letterSpacing: 1.2,
                  ),
                ),
                Text(
                  'Master Your Time',
                  style: GoogleFonts.outfit(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
              ),
              child: const Icon(
                Icons.auto_awesome,
                color: Color(0xFF00D2FF),
                size: 24,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.03),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
          ),
          child: Row(
            children: [
              const Icon(Icons.format_quote, color: Colors.white30, size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  quote,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                    color: Colors.white70,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTimeOverview(CountdownProvider provider) {
    final remaining = provider.remainingTime;
    final days = remaining.inDays;
    final hours = remaining.inHours.remainder(24);
    final minutes = remaining.inMinutes.remainder(60);
    final seconds = remaining.inSeconds.remainder(60);

    return Center(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 40),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.02),
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _TimeItem(value: days.toString(), label: 'Days'),
                _TimeDivider(),
                _TimeItem(
                  value: hours.toString().padLeft(2, '0'),
                  label: 'Hrs',
                ),
                _TimeDivider(),
                _TimeItem(
                  value: minutes.toString().padLeft(2, '0'),
                  label: 'Min',
                ),
                _TimeDivider(),
                _TimeItem(
                  value: seconds.toString().padLeft(2, '0'),
                  label: 'Sec',
                ),
              ],
            ),
            const SizedBox(height: 32),
            Text(
              'REMAINING OPPORTUNITY',
              style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.white24,
                letterSpacing: 2.0,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: GoogleFonts.outfit(
        fontSize: 12,
        fontWeight: FontWeight.w800,
        color: Colors.white38,
        letterSpacing: 2.5,
      ),
    );
  }

  Widget _buildValueList(CountdownProvider provider, NumberFormat format) {
    return Column(
      children: [
        _ModernValueCard(
          title: 'Value/Day',
          amount: format.format(provider.valuePerDay),
          subtitle: 'Daily potential earnings',
          icon: Icons.brightness_high_rounded,
          color: const Color(0xFF00D2FF),
        ),
        const SizedBox(height: 16),
        _ModernValueCard(
          title: 'Value/Min',
          amount: format.format(provider.valuePerMinute),
          subtitle: 'What every minute is worth',
          icon: Icons.timer_outlined,
          color: const Color(0xFF9D50BB),
        ),
        const SizedBox(height: 16),
        _ModernValueCard(
          title: 'Value/Sec',
          amount: format.format(provider.valuePerSecond),
          subtitle: 'A heartbeat of value',
          icon: Icons.bolt_rounded,
          color: const Color(0xFFFDC830),
        ),
      ],
    );
  }

  Widget _buildProgressSection(CountdownProvider provider) {
    final percentage = (provider.progress * 100).toStringAsFixed(1);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildSectionTitle('JOURNEY PROGRESS'),
            Text(
              '$percentage%',
              style: GoogleFonts.outfit(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF00D2FF),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Container(
            height: 12,
            width: double.infinity,
            color: Colors.white.withValues(alpha: 0.05),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: provider.progress,
              child: Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00D2FF), Color(0xFF3A7BD5)],
                  ),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00D2FF).withValues(alpha: 0.3),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Keep pushing. The finish line is closer than you think.',
          style: TextStyle(fontSize: 12, color: Colors.white38),
        ),
      ],
    );
  }
}

class _TimeItem extends StatelessWidget {
  final String value;
  final String label;

  const _TimeItem({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.outfit(
            fontSize: 40,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            letterSpacing: -1,
          ),
        ),
        Text(
          label.toUpperCase(),
          style: GoogleFonts.outfit(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            color: Colors.white38,
            letterSpacing: 1.0,
          ),
        ),
      ],
    );
  }
}

class _TimeDivider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      height: 20,
      width: 1,
      color: Colors.white10,
    );
  }
}

class _ModernValueCard extends StatelessWidget {
  final String title;
  final String amount;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _ModernValueCard({
    required this.title,
    required this.amount,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.03),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Colors.white24,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  amount,
                  style: GoogleFonts.outfit(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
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
