import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../domain/usecases/get_match_by_id.dart';
import '../../domain/usecases/get_match_stats.dart';
import '../../domain/usecases/get_matches_by_date.dart';
import 'home_page.dart';
import 'explore_page.dart';

class MainNavigationPage extends StatefulWidget {
  final GetMatchesByDate getMatchesByDate;
  final GetMatchById getMatchById;
  final GetMatchStats getMatchStats;

  const MainNavigationPage({
    super.key,
    required this.getMatchesByDate,
    required this.getMatchById,
    required this.getMatchStats,
  });

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _currentIndex = 1;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      ExplorePage(
        getMatchById: widget.getMatchById,
        getMatchStats: widget.getMatchStats,
      ),
      HomePage(
        getMatchesByDate: widget.getMatchesByDate,
        getMatchById: widget.getMatchById,
        getMatchStats: widget.getMatchStats,
      ),
      const _PlaceholderPage(
        title: 'Teams',
        icon: Icons.groups_rounded,
        description: 'Equipos participantes, plantillas y estadísticas.',
      ),
      const _PlaceholderPage(
        title: 'News',
        icon: Icons.newspaper_rounded,
        description: 'Últimas noticias y novedades del Mundial 2026.',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              children: [
                Expanded(
                  child: _buildNavItem(
                    0,
                    Icons.explore_outlined,
                    Icons.explore_rounded,
                    'Home',
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    1,
                    Icons.scoreboard_outlined,
                    Icons.scoreboard_rounded,
                    'Matches',
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    2,
                    Icons.groups_outlined,
                    Icons.groups_rounded,
                    'Teams',
                  ),
                ),
                Expanded(
                  child: _buildNavItem(
                    3,
                    Icons.newspaper_outlined,
                    Icons.newspaper_rounded,
                    'News',
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(
    int index,
    IconData inactiveIcon,
    IconData activeIcon,
    String label,
  ) {
    final isSelected = _currentIndex == index;

    return InkWell(
      onTap: () => setState(() => _currentIndex = index),
      borderRadius: BorderRadius.circular(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF1E1E2C) : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(
              isSelected ? activeIcon : inactiveIcon,
              color: isSelected ? Colors.white : Colors.grey[400],
              size: 22,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            style: GoogleFonts.outfit(
              color: isSelected ? const Color(0xFF1E1E2C) : Colors.grey[400],
              fontSize: 10,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          ),
          const SizedBox(height: 2),
        ],
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  final String title;
  final IconData icon;
  final String description;

  const _PlaceholderPage({
    required this.title,
    required this.icon,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FA),
      appBar: AppBar(
        title: Text(
          title,
          style: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E1E2C),
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Icon(icon, size: 64, color: const Color(0xFF1E1E2C)),
              ),
              const SizedBox(height: 24),
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E1E2C),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                description,
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
