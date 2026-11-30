import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ===================== MÀU SẮC (theo Figma) =====================
const kBackground = Color(0xFFF8FAFC); // Scaffold
const kTextDark = Color(0xFF0F172A);
const kTextGrey = Color(0xFF64748B);
const kTextBody = Color(0xFF475569);
const kPill = Color(0xFFF1F5F9);
const kDivider = Color(0xFFE2E8F0);
const kCardBorder = Color(0xFFF1F5F9);
const kBlue = Color(0xFF3B7DD8);

const String kFont = 'Inter';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile',
      theme: ThemeData(fontFamily: kFont, scaffoldBackgroundColor: kBackground),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackground,
      body: Center(
        // Scaffold 390px
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 390),
          child: const SingleChildScrollView(
            // padding: top 44, right 24, bottom 36, left 24
            padding: EdgeInsets.fromLTRB(24, 44, 24, 36),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _TopBar(),
                SizedBox(height: 24),
                _ProfileHeader(),
                SizedBox(height: 24),
                _StatsCard(),
                SizedBox(height: 24),
                _AboutMe(),
                SizedBox(height: 24),
                _Skills(),
                SizedBox(height: 24),
                _FeaturedProjects(),
                SizedBox(height: 24),
                _ContactCard(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ===================== 1. TOP BAR =====================
class _TopBar extends StatelessWidget {
  const _TopBar();

  Widget _button(IconData icon) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kDivider),
      ),
      child: Icon(icon, size: 18, color: kTextDark),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _button(Icons.arrow_back_ios_new),
        const Text(
          'Profile',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: kTextDark,
          ),
        ),
        _button(Icons.share),
      ],
    );
  }
}

// ===================== 2. PROFILE HEADER =====================
class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader();

  @override
  Widget build(BuildContext context) {
    const double avatar = 140; // Avatar 140px
    const double portrait = 128; // Portrait 128px
    const double badge = 32; // Verified badge 32px
    const double ring = 3; // Neutral ring 3px

    return Column(
      children: [
        SizedBox(
          width: avatar,
          height: avatar,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: avatar,
                height: avatar,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  border: Border.all(color: kDivider, width: ring),
                ),
                child: ClipOval(
                  child: SizedBox(
                    width: portrait,
                    height: portrait,
                    child: Image.asset(
                      'images/doraemon.png',
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(
                        color: const Color(0xFFCBD5E1),
                        child: const Icon(
                          Icons.person,
                          size: 80,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 2,
                bottom: 2,
                child: Container(
                  width: badge,
                  height: badge,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: kBlue,
                    border: Border.all(color: Colors.white, width: 3),
                  ),
                  child: const Icon(Icons.check, size: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Alex Rivers',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: kTextDark,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Lead Mobile Engineer',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: kTextGrey,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 30,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: kPill,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.location_on, size: 14, color: kTextBody),
              SizedBox(width: 4),
              Text(
                'Tokyo, Japan',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: kTextBody,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ===================== 3. STATS CARD =====================
class _StatsCard extends StatelessWidget {
  const _StatsCard();

  Widget _item(String value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: kTextDark,
            height: 1.2,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: kTextGrey,
            height: 1.25,
          ),
        ),
      ],
    );
  }

  Widget _divider() => Container(width: 1, height: 28, color: kDivider);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 78,
      // Padding dọc 18 của Figma làm nội dung (43px) vượt vùng chứa (42px),
      // nên chỉ giữ padding ngang và căn giữa theo chiều dọc.
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kCardBorder),
        boxShadow: const [
          // 0 8 18, màu #0F1729 5%
          BoxShadow(
            color: Color(0x0D0F1729),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _item('148', 'Projects'),
          _divider(),
          _item('9 Yrs', 'Experience'),
          _divider(),
          _item('4.9', 'Rating'),
        ],
      ),
    );
  }
}

// ===================== 4. ABOUT ME =====================
class _AboutMe extends StatelessWidget {
  const _AboutMe();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Heading('About Me'),
        SizedBox(height: 8), // gap 8
        Text(
          'Passionate Lead Mobile Engineer specialized in Flutter, Dart, and '
          'building high-performance cross-platform applications. Focused on '
          'elegant architecture, intuitive UX, and design systems.',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            height: 21 / 14, // line-height 21px
            color: kTextBody,
          ),
        ),
      ],
    );
  }
}

class _Heading extends StatelessWidget {
  final String text;
  const _Heading(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: kTextDark,
      ),
    );
  }
}

// ===================== 5. SKILLS & EXPERTISE =====================
class _Skills extends StatelessWidget {
  const _Skills();

  Widget _chip(IconData icon, String label, Color bg, Color fg) {
    return Container(
      height: 32,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: fg),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: fg,
              height: 1,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Heading('Skills & Expertise'),
        const SizedBox(height: 10),
        Row(
          children: [
            _chip(Icons.flutter_dash, 'Flutter', const Color(0xFFE0F2FE),
                const Color(0xFF0369A1)),
            const SizedBox(width: 10),
            _chip(Icons.code, 'Dart', const Color(0xFFDCFCE7),
                const Color(0xFF15803D)),
            const SizedBox(width: 10),
            _chip(Icons.layers, 'Clean Arch', const Color(0xFFFFE4E6),
                const Color(0xFFBE123C)),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _chip(Icons.design_services, 'UI/UX', const Color(0xFFF3E8FF),
                const Color(0xFF7E22CE)),
            const SizedBox(width: 10),
            _chip(Icons.local_fire_department, 'Firebase',
                const Color(0xFFFEF3C7), const Color(0xFFB45309)),
          ],
        ),
      ],
    );
  }
}

// ===================== 6. FEATURED PROJECTS =====================
class _FeaturedProjects extends StatelessWidget {
  const _FeaturedProjects();

  Widget _card({
    required Widget image,
    required String title,
    required String subtitle,
  }) {
    return Container(
      width: 165,
      height: 145,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: kCardBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 165, height: 85, child: image),
          Padding(
            padding: const EdgeInsets.all(10), // Content padding 10
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: kTextDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11, color: kTextGrey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _Heading('Featured Projects'),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween, // 342px
          children: [
            _card(
              image: Container(
                color: const Color(0xFF9CA3AF),
                child: const Icon(
                  Icons.shopping_cart_outlined,
                  size: 40,
                  color: Colors.white,
                ),
              ),
              title: 'E-Shop Flutter',
              subtitle: 'Mobile App • 2026',
            ),
            _card(
              image: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomLeft,
                    end: Alignment.topRight,
                    colors: [
                      Color(0xFF2563EB),
                      Color(0xFF7C3AED),
                      Color(0xFFD946EF),
                    ],
                  ),
                ),
              ),
              title: 'Crypto Vault',
              subtitle: 'Finance • Clean Arch',
            ),
          ],
        ),
      ],
    );
  }
}

// ===================== 7. CONTACT CARD =====================
class _ContactCard extends StatelessWidget {
  const _ContactCard();

  Widget _row(IconData icon, String text, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34, // Icon Box 34x34
            decoration: BoxDecoration(
              color: kPill,
              borderRadius: BorderRadius.circular(10), // Radius 10
            ),
            child: Icon(icon, size: 18, color: kTextBody),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
                color: bold ? kTextDark : kTextBody,
              ),
            ),
          ),
          const Icon(Icons.chevron_right, size: 20, color: kTextGrey),
        ],
      ),
    );
  }

  Widget _line() => Container(height: 1, color: kCardBorder); // Divider 1px

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20), // Radius 20
        boxShadow: const [
          // 0 4 12
          BoxShadow(
            color: Color(0x0D0F1729),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _row(Icons.alternate_email, 'Contact Information', bold: true),
          _line(),
          _row(Icons.email, 'alex.rivers@email.com'),
          _line(),
          _row(Icons.phone, '+81 (90) 1234-5678'),
        ],
      ),
    );
  }
}
