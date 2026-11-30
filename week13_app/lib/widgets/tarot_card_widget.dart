import 'package:flutter/material.dart';

import 'package:week13_app/models/tarot_card.dart';
import 'package:week13_app/widgets/tarot_illustration_painter.dart';

/// Renders the back face of a tarot card with a mystical deep-navy star pattern.
class TarotCardBack extends StatelessWidget {
  /// Creates a [TarotCardBack] widget.
  const TarotCardBack({
    super.key,
    this.width = 190,
    this.height = 310,
  });

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFF1E1F3B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF3E4374), width: 1.5),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x66000000),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0x558F98D6), width: 1),
          ),
          child: const Center(
            child: Icon(
              Icons.auto_awesome,
              color: Color(0xAA959DE5),
              size: 28,
            ),
          ),
        ),
      ),
    );
  }
}

/// Renders the tarot front face with vintage parchment texture, Roman numerals,
/// custom painted artwork, and Korean label matching the design.
class TarotCardFront extends StatelessWidget {
  /// Creates a [TarotCardFront] widget.
  const TarotCardFront({
    super.key,
    required this.card,
    this.width = 190,
    this.height = 310,
  });

  final TarotCard card;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFFEFE8D8),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFD6C8AF), width: 1.5),
        boxShadow: const <BoxShadow>[
          BoxShadow(
            color: Color(0x88000000),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0x887D705C), width: 1),
          ),
          child: Column(
            children: <Widget>[
              const SizedBox(height: 6),
              // Roman Numeral Header
              Text(
                card.number,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                  color: Color(0xFF5E5042),
                  fontFamily: 'serif',
                ),
              ),
              const SizedBox(height: 4),

              // Artwork canvas
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: CustomPaint(
                      painter: TarotIllustrationPainter(cardType: card.cardType),
                      size: Size.infinite,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 4),
              // Korean Title
              Text(
                card.name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                  color: Color(0xFF42372E),
                ),
              ),
              const SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
  }
}
