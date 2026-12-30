import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/profile_model.dart';

const Color _profileBackground = Color(0xFFFDF9F4);
const Color _profileGreen = Color(0xFF203D34);

class ProfilePage extends StatelessWidget {
  const ProfilePage({
    super.key,
    required this.onBack,
    required this.onBookings,
    required this.onLogout,
    required this.onUnavailable,
  });

  final VoidCallback onBack;
  final VoidCallback onBookings;
  final VoidCallback onLogout;
  final ValueChanged<String> onUnavailable;

  static const ProfileModel user = ProfileModel(
    name: 'Ekta Thapa',
    phone: '+977 9841302515',
    email: 'ektathapa13@gmail.com',
    upcoming: 2,
    events: 12,
    points: '1.2K',
  );

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: _profileBackground,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 20),
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 22),
            _buildUserDetails(),
            const SizedBox(height: 28),
            _buildStats(),
            const SizedBox(height: 30),
            _buildMenu(),
            const SizedBox(height: 20),
            _buildLogoutButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SizedBox(
      height: 66,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              onPressed: onBack,
              tooltip: 'Back to home',
              icon: const Icon(Icons.arrow_back, size: 25),
            ),
          ),
          Text(
            'Profile',
            style: GoogleFonts.poppins(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              onPressed: () => onUnavailable('Settings'),
              tooltip: 'Settings',
              icon: const Icon(Icons.settings_outlined, size: 28),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserDetails() {
    return Row(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: _profileGreen,
              child: Text(
                user.initial,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
            Positioned(
              right: 0,
              bottom: -2,
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: const Color(0xFFE0DEDC),
                  border: Border.all(color: _profileBackground, width: 2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.camera_alt_outlined,
                  size: 17,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      user.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  OutlinedButton.icon(
                    onPressed: () => onUnavailable('Edit profile'),
                    icon: const Icon(Icons.edit_outlined, size: 13),
                    label: Text(
                      'Edit Profile',
                      style: GoogleFonts.poppins(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFE98946),
                      side: const BorderSide(color: Color(0xFFFFB27F)),
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: const Size(0, 28),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      visualDensity: VisualDensity.compact,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              _contactRow(Icons.phone_outlined, user.phone),
              const SizedBox(height: 3),
              _contactRow(Icons.mail_outline, user.email),
            ],
          ),
        ),
      ],
    );
  }

  Widget _contactRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 17, color: Colors.black54),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: Colors.black54,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStats() {
    return Row(
      children: [
        _statCard('${user.upcoming}', 'upcoming'),
        const SizedBox(width: 14),
        _statCard('${user.events}', 'Events'),
        const SizedBox(width: 14),
        _statCard(user.points, 'Points'),
      ],
    );
  }

  Widget _statCard(String value, String label) {
    return Expanded(
      child: Container(
        height: 78,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
            Text(
              label,
              style: GoogleFonts.poppins(
                fontSize: 14,
                height: 1.15,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenu() {
    final items = [
      _MenuItem(
        icon: Icons.favorite,
        label: 'My Bookings',
        iconColor: const Color(0xFFE84D45),
        tileColor: const Color(0xFFF9E0DF),
        onTap: onBookings,
      ),
      _MenuItem(
        icon: Icons.star,
        label: 'My Reviews',
        iconColor: const Color(0xFFE9A43A),
        tileColor: const Color(0xFFFFF0D8),
        onTap: () => onUnavailable('My Reviews'),
      ),
      _MenuItem(
        icon: Icons.notifications,
        label: 'Notifications',
        iconColor: const Color(0xFF58A75E),
        tileColor: const Color(0xFFE3F4E4),
        onTap: () => onUnavailable('Notifications'),
      ),
      _MenuItem(
        icon: Icons.credit_card,
        label: 'Payment Methods',
        iconColor: const Color(0xFFAA46D1),
        tileColor: const Color(0xFFF0E1F7),
        onTap: () => onUnavailable('Payment methods'),
      ),
      _MenuItem(
        icon: Icons.headphones,
        label: 'Help & Support',
        iconColor: const Color(0xFF5A6EEA),
        tileColor: const Color(0xFFE3E9FF),
        onTap: () => onUnavailable('Help and support'),
      ),
      _MenuItem(
        icon: Icons.shield_outlined,
        label: 'Privacy Policy',
        onTap: () => onUnavailable('Privacy policy'),
      ),
      _MenuItem(
        icon: Icons.info_outline,
        label: 'About Gatherly',
        onTap: () => onUnavailable('About Gatherly'),
      ),
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.16),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          for (var index = 0; index < items.length; index++) ...[
            _menuRow(items[index]),
            if (index != items.length - 1)
              const Divider(height: 1, color: Color(0xFFE2E2E2)),
          ],
        ],
      ),
    );
  }

  Widget _menuRow(_MenuItem item) {
    return SizedBox(
      height: 50,
      child: InkWell(
        onTap: item.onTap,
        child: Row(
          children: [
            Container(
              width: 25,
              height: 25,
              decoration: item.tileColor == null
                  ? null
                  : BoxDecoration(
                      color: item.tileColor,
                      borderRadius: BorderRadius.circular(7),
                    ),
              child: Icon(
                item.icon,
                size: 17,
                color: item.iconColor ?? Colors.black87,
              ),
            ),
            const SizedBox(width: 16),
            Text(
              item.label,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutButton() {
    return Material(
      color: Colors.white,
      elevation: 4,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(15),
      child: InkWell(
        onTap: onLogout,
        borderRadius: BorderRadius.circular(15),
        child: SizedBox(
          height: 48,
          width: double.infinity,
          child: Row(
            children: [
              const SizedBox(width: 10),
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFFF9DEDC),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.logout,
                  color: Color(0xFFE94B43),
                  size: 21,
                ),
              ),
              const SizedBox(width: 16),
              Text(
                'Log Out',
                style: GoogleFonts.poppins(
                  color: const Color(0xFFE4433B),
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuItem {
  const _MenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor,
    this.tileColor,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? tileColor;
}