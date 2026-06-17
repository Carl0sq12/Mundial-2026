import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/utils/country_utils.dart';
import '../../domain/usecases/get_match_by_id.dart';
import '../../domain/usecases/get_match_stats.dart';
import 'match_detail_page.dart';
import '../../../../core/utils/mock_data.dart';

class ExplorePage extends StatelessWidget {
  final GetMatchById getMatchById;
  final GetMatchStats getMatchStats;

  const ExplorePage({
    super.key,
    required this.getMatchById,
    required this.getMatchStats,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FA),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Explorar',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.bold,
            color: const Color(0xFF1E1E2C),
            fontSize: 18,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Today's Features title
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Text(
                "Today's Features",
                style: GoogleFonts.playfairDisplay(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E1E2C),
                ),
              ),
            ),

            // Horizontal Features Cards
            SizedBox(
              height: 250,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                children: [
                  _buildFeatureCard(
                    context,
                    homeTeam: 'México',
                    awayTeam: 'Argentina',
                    title: 'Próximo\nGran Choque',
                    stadium: 'Stadium • Los Angeles',
                    bgColors: [
                      const Color(0xFFC85B42),
                      const Color(0xFF9E3E2A),
                    ],
                    matchId: 2003, // SPA vs ARG or any mock
                    imagePath: 'assets/images/stadium_la.png',
                  ),
                  _buildFeatureCard(
                    context,
                    homeTeam: 'Brasil',
                    awayTeam: 'Alemania',
                    title: 'La Batalla\nde Gigantes',
                    stadium: 'Hard Rock Stadium • Miami',
                    bgColors: [
                      const Color(0xFF536942),
                      const Color(0xFF384B2C),
                    ],
                    matchId: 2002, // BRA vs GER
                    imagePath: 'assets/images/stadium_miami.png',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Figura del Día
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF70734F), // Olive green
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF70734F).withValues(alpha: 0.3),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // Messi Avatar
                    Container(
                      width: 76,
                      height: 76,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        border: Border.all(color: Colors.white, width: 2.5),
                        image: const DecorationImage(
                          image: NetworkImage(
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRkY76SwhVvC6yq_wZ1rQ8b4N1Wp3f5a2nCUA&s',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 18),
                    // Text
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Figura del Día:',
                            style: GoogleFonts.outfit(
                              color: Colors.white.withValues(alpha: 0.8),
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '"Lio" Messi',
                            style: GoogleFonts.playfairDisplay(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Listo para liderar a la Albiceleste en su debut de grupo.',
                            style: GoogleFonts.outfit(
                              color: Colors.white.withValues(alpha: 0.7),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureCard(
    BuildContext context, {
    required String homeTeam,
    required String awayTeam,
    required String title,
    required String stadium,
    required List<Color> bgColors,
    required int matchId,
    required String imagePath,
  }) {
    return Container(
      width: 200,
      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            bgColors[0].withValues(alpha: 0.65),
            BlendMode.multiply,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: bgColors[0].withValues(alpha: 0.4),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(28),
          onTap: () {
            final mockMatch = MockData.getMatchById(matchId);
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => MatchDetailPage(
                  matchId: matchId,
                  match: mockMatch,
                  getMatchById: getMatchById,
                  getMatchStats: getMatchStats,
                ),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top match teams & flags
                Row(
                  children: [
                    Text(
                      homeTeam.substring(0, 3).toUpperCase(),
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(width: 4),
                    CountryUtils.getFlagWidget(homeTeam, size: 20),
                    const SizedBox(width: 6),
                    Text(
                      'vs',
                      style: GoogleFonts.playfairDisplay(
                        color: Colors.white70,
                        fontStyle: FontStyle.italic,
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(width: 6),
                    CountryUtils.getFlagWidget(awayTeam, size: 20),
                    const SizedBox(width: 4),
                    Text(
                      awayTeam.substring(0, 3).toUpperCase(),
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                // Main Bold title
                Text(
                  title,
                  style: GoogleFonts.playfairDisplay(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 8),
                // Stadium
                Text(
                  stadium,
                  style: GoogleFonts.outfit(
                    color: Colors.white70,
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
