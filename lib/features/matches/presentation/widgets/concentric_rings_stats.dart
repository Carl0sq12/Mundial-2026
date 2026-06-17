import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ConcentricRingsStats extends StatefulWidget {
  final String homeTeam;
  final String awayTeam;
  final double possession; // home percentage (0.0 to 1.0)
  final double shotsOnTarget; // home percentage of total shots
  final double fouls; // home percentage of total fouls

  const ConcentricRingsStats({
    super.key,
    required this.homeTeam,
    required this.awayTeam,
    this.possession = 0.52,
    this.shotsOnTarget = 0.57,
    this.fouls = 0.47,
  });

  @override
  State<ConcentricRingsStats> createState() => _ConcentricRingsStatsState();
}

class _ConcentricRingsStatsState extends State<ConcentricRingsStats>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: 250,
          height: 250,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.cyan.withValues(alpha: 0.05),
                blurRadius: 40,
                spreadRadius: 5,
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              CustomPaint(
                size: const Size(250, 250),
                painter: RingsPainter(
                  possessionProgress: widget.possession * _animation.value,
                  shotsProgress: widget.shotsOnTarget * _animation.value,
                  foulsProgress: widget.fouls * _animation.value,
                ),
              ),
              // Center text
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.homeTeam.toUpperCase(),
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'vs',
                    style: GoogleFonts.playfairDisplay(
                      color: Colors.white60,
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    widget.awayTeam.toUpperCase(),
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
              // Curved/Circular labels positioning
              Positioned(
                top: 48,
                child: Text(
                  'Shots on Target',
                  style: GoogleFonts.outfit(
                    color: Colors.yellow[300]!.withValues(alpha: 0.8),
                    fontSize: 8,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Positioned(
                left: 38,
                top: 110,
                child: RotationTransition(
                  turns: const AlwaysStoppedAnimation(-0.25),
                  child: Text(
                    'Possession',
                    style: GoogleFonts.outfit(
                      color: Colors.cyan[300]!.withValues(alpha: 0.8),
                      fontSize: 8,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 58,
                top: 110,
                child: RotationTransition(
                  turns: const AlwaysStoppedAnimation(0.25),
                  child: Text(
                    'Fouls',
                    style: GoogleFonts.outfit(
                      color: Colors.pink[300]!.withValues(alpha: 0.8),
                      fontSize: 8,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class RingsPainter extends CustomPainter {
  final double possessionProgress;
  final double shotsProgress;
  final double foulsProgress;

  RingsPainter({
    required this.possessionProgress,
    required this.shotsProgress,
    required this.foulsProgress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final double strokeWidth = 10;
    final double gap = 18;

    // Rings radii
    final double outerRadius = (size.width / 2) - 10; // Yellow (Shots)
    final double middleRadius = outerRadius - gap; // Cyan (Possession)
    final double innerRadius = middleRadius - gap; // Pink (Fouls)

    // Paint options
    final bgPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Outer Ring (Yellow/Shots) - sweep from 150 to 390 degrees (240 deg active arc)
    final double startAngle = 140 * pi / 180;
    final double totalSweepAngle = 260 * pi / 180;

    // Draw backgrounds
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: outerRadius),
      startAngle,
      totalSweepAngle,
      false,
      bgPaint,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: middleRadius),
      startAngle,
      totalSweepAngle,
      false,
      bgPaint,
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: innerRadius),
      startAngle,
      totalSweepAngle,
      false,
      bgPaint,
    );

    // Active Paints
    final yellowPaint = Paint()
      ..shader = LinearGradient(
        colors: [Colors.yellow[300]!, Colors.amber[700]!],
      ).createShader(Rect.fromCircle(center: center, radius: outerRadius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final cyanPaint = Paint()
      ..shader = LinearGradient(
        colors: [Colors.cyan[300]!, Colors.teal[600]!],
      ).createShader(Rect.fromCircle(center: center, radius: middleRadius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final pinkPaint = Paint()
      ..shader = LinearGradient(
        colors: [Colors.pink[300]!, Colors.red[600]!],
      ).createShader(Rect.fromCircle(center: center, radius: innerRadius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Draw active arcs
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: outerRadius),
      startAngle,
      totalSweepAngle * shotsProgress,
      false,
      yellowPaint,
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: middleRadius),
      startAngle,
      totalSweepAngle * possessionProgress,
      false,
      cyanPaint,
    );

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: innerRadius),
      startAngle,
      totalSweepAngle * foulsProgress,
      false,
      pinkPaint,
    );
  }

  @override
  bool shouldRepaint(covariant RingsPainter oldDelegate) {
    return oldDelegate.possessionProgress != possessionProgress ||
        oldDelegate.shotsProgress != shotsProgress ||
        oldDelegate.foulsProgress != foulsProgress;
  }
}
