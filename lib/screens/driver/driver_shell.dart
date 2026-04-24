import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_theme.dart';
import 'driver_dashboard_screen.dart';
import 'driver_profile_screen.dart';

// ─────────────────────────────────────────────
//  TRIPS PLACEHOLDER SCREEN
// ─────────────────────────────────────────────
class _DriverTripsScreen extends StatelessWidget {
  const _DriverTripsScreen();

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> mockTrips = [
      {
        'type': 'Cardiac Arrest',
        'location': 'Ayala Center Cebu',
        'hospital': 'Chong Hua Hospital',
        'date': 'Today, 09:14 AM',
        'status': 'Completed',
        'statusColor': AppTheme.success,
        'icon': Icons.check_circle_rounded,
      },
      {
        'type': 'Road Accident',
        'location': 'N. Escario St., Cebu City',
        'hospital': 'Cebu Doctors\' Hospital',
        'date': 'Today, 07:02 AM',
        'status': 'Completed',
        'statusColor': AppTheme.success,
        'icon': Icons.check_circle_rounded,
      },
      {
        'type': 'Breathing Difficulty',
        'location': 'SM City Cebu, Cebu City',
        'hospital': 'Vicente Sotto Memorial',
        'date': 'Yesterday, 11:45 PM',
        'status': 'Cancelled',
        'statusColor': AppTheme.crimson,
        'icon': Icons.cancel_rounded,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FC),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: Colors.white,
            elevation: 0,
            automaticallyImplyLeading: false,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(1),
              child: Container(height: 1, color: AppTheme.border),
            ),
            title: Row(
              children: [
                Container(
                  width: 44, height: 44,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF1A35), AppTheme.crimson],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(13),
                    boxShadow: [BoxShadow(color: AppTheme.crimson.withOpacity(0.38), blurRadius: 12, offset: const Offset(0, 5))],
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Trip History',
                        style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
                    Text('Your completed dispatches',
                        style: GoogleFonts.outfit(fontSize: 10.5, color: AppTheme.textLight, fontWeight: FontWeight.w500)),
                  ],
                ),
              ],
            ),
          ),

          // Summary cards
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
              child: Row(
                children: [
                  _TripStatCard(
                    value: '2',
                    label: 'Completed',
                    color: AppTheme.success,
                    icon: Icons.check_circle_rounded,
                  ),
                  const SizedBox(width: 10),
                  _TripStatCard(
                    value: '1',
                    label: 'Cancelled',
                    color: AppTheme.crimson,
                    icon: Icons.cancel_rounded,
                  ),
                  const SizedBox(width: 10),
                  _TripStatCard(
                    value: '3',
                    label: 'Total',
                    color: AppTheme.blue,
                    icon: Icons.list_alt_rounded,
                  ),
                ],
              ),
            ),
          ),

          // Section label
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 26, 20, 12),
              child: Row(
                children: [
                  Container(
                    width: 4, height: 16,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppTheme.crimson, AppTheme.crimsonDark],
                        begin: Alignment.topCenter, end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text("TODAY'S TRIPS",
                      style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w700, color: AppTheme.textLight, letterSpacing: 1.3)),
                ],
              ),
            ),
          ),

          // Trip list
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 40),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, i) {
                  final trip = mockTrips[i];
                  final color = trip['statusColor'] as Color;
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: color.withOpacity(0.12)),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 16, offset: const Offset(0, 5)),
                      ],
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 52, height: 52,
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.09),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: color.withOpacity(0.2)),
                          ),
                          child: Icon(trip['icon'] as IconData, color: color, size: 24),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(trip['type'],
                                        style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w800, color: AppTheme.textDark)),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: color.withOpacity(0.09),
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(color: color.withOpacity(0.22)),
                                    ),
                                    child: Text(trip['status'],
                                        style: GoogleFonts.outfit(fontSize: 10, fontWeight: FontWeight.w700, color: color)),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              _TripDetailRow(icon: Icons.location_on_rounded, text: trip['location'], color: AppTheme.blue),
                              const SizedBox(height: 3),
                              _TripDetailRow(icon: Icons.local_hospital_rounded, text: trip['hospital'], color: AppTheme.textLight),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  const Icon(Icons.schedule_rounded, size: 12, color: AppTheme.textLight),
                                  const SizedBox(width: 4),
                                  Text(trip['date'],
                                      style: GoogleFonts.outfit(fontSize: 11.5, color: AppTheme.textLight, fontWeight: FontWeight.w500)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
                childCount: mockTrips.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TripDetailRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;
  const _TripDetailRow({required this.icon, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 13, color: color),
        const SizedBox(width: 5),
        Expanded(
          child: Text(text,
              style: GoogleFonts.outfit(fontSize: 12.5, color: AppTheme.textMid),
              overflow: TextOverflow.ellipsis),
        ),
      ],
    );
  }
}

class _TripStatCard extends StatelessWidget {
  final String value;
  final String label;
  final Color color;
  final IconData icon;
  const _TripStatCard({required this.value, required this.label, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.fromLTRB(14, 18, 14, 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: color.withOpacity(0.12)),
          boxShadow: [BoxShadow(color: color.withOpacity(0.10), blurRadius: 16, offset: const Offset(0, 5))],
        ),
        child: Column(
          children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                color: color.withOpacity(0.09),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: color.withOpacity(0.18)),
              ),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(height: 10),
            Text(value, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w900, color: AppTheme.textDark)),
            const SizedBox(height: 2),
            Text(label, style: GoogleFonts.outfit(fontSize: 10.5, color: AppTheme.textLight)),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  SHELL
// ─────────────────────────────────────────────
class DriverShell extends StatefulWidget {
  const DriverShell({super.key});

  @override
  State<DriverShell> createState() => _DriverShellState();
}

class _DriverShellState extends State<DriverShell> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    DriverDashboardScreen(),
    _DriverTripsScreen(),
    DriverProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: _DriverBottomNav(
        currentIndex: _currentIndex,
        onTap: (i) {
          HapticFeedback.selectionClick();
          setState(() => _currentIndex = i);
        },
      ),
    );
  }
}

// ─────────────────────────────────────────────
//  BOTTOM NAV
// ─────────────────────────────────────────────
class _DriverBottomNav extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const _DriverBottomNav({required this.currentIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: const EdgeInsets.fromLTRB(16, 0, 16, 14),
      child: Container(
        height: 72,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppTheme.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 32,
              offset: const Offset(0, 12),
            ),
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _DriverNavItem(
              icon: Icons.dashboard_rounded,
              label: 'Dashboard',
              index: 0,
              current: currentIndex,
              onTap: onTap,
            ),
            _DriverNavItem(
              icon: Icons.history_rounded,
              label: 'Trips',
              index: 1,
              current: currentIndex,
              onTap: onTap,
            ),
            _DriverNavItem(
              icon: Icons.person_rounded,
              label: 'Profile',
              index: 2,
              current: currentIndex,
              onTap: onTap,
            ),
          ],
        ),
      ),
    );
  }
}

class _DriverNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int index;
  final int current;
  final Function(int) onTap;
  final int? badge;

  const _DriverNavItem({
    required this.icon,
    required this.label,
    required this.index,
    required this.current,
    required this.onTap,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final active = index == current;
    return GestureDetector(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
            horizontal: active ? 26 : 20, vertical: 10),
        decoration: BoxDecoration(
          gradient: active
              ? const LinearGradient(
                  colors: [Color(0xFFFF1A35), Color(0xFFD0021B)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: active ? null : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          boxShadow: active
              ? [
                  BoxShadow(
                      color: AppTheme.crimson.withOpacity(0.40),
                      blurRadius: 16,
                      offset: const Offset(0, 6))
                ]
              : [],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    icon,
                    key: ValueKey('$label-$active'),
                    color: active ? Colors.white : AppTheme.textLight,
                    size: 22,
                  ),
                ),
                if (badge != null && badge! > 0)
                  Positioned(
                    top: -4,
                    right: -6,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: const BoxDecoration(
                          color: AppTheme.warning, shape: BoxShape.circle),
                      child: Center(
                        child: Text('$badge',
                            style: GoogleFonts.outfit(
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                                color: Colors.white)),
                      ),
                    ),
                  ),
              ],
            ),
            if (active) ...[
              const SizedBox(width: 8),
              Text(label,
                  style: GoogleFonts.outfit(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
            ],
          ],
        ),
      ),
    );
  }
}
