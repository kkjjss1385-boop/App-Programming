import 'package:flutter/material.dart';

import 'package:week13_app/models/tarot_card.dart';
import 'package:week13_app/services/fortune_network_service.dart';

/// Bottom fortune interpretation card matching the uploaded screenshot with network advice.
class FortuneBottomSheet extends StatelessWidget {
  /// Creates a [FortuneBottomSheet] widget.
  const FortuneBottomSheet({
    super.key,
    required this.card,
    required this.networkAdvice,
    required this.isLoadingAdvice,
    this.onSave,
    this.onRefreshAdvice,
  });

  /// The active [TarotCard].
  final TarotCard card;

  /// Network-fetched inspirational quote or advice.
  final NetworkAdvice? networkAdvice;

  /// Whether network fetching is currently active.
  final bool isLoadingAdvice;

  /// Callback when user taps '오늘의 기록에 저장'.
  final VoidCallback? onSave;

  /// Callback to re-request advice over network.
  final VoidCallback? onRefreshAdvice;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: Color(0xFF1E1F35),
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Color(0x66000000),
            blurRadius: 30,
            offset: Offset(0, -6),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          // Drag handle pill
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 18),

          // Title & direction chip
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Text(
                card.name,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF2B2E4A),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  card.direction,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF9EA3C7),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),
          // Keywords row
          Text(
            card.keywords,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Color(0xFFD4AF7C),
              letterSpacing: 0.5,
            ),
          ),

          const SizedBox(height: 10),
          // Warm interpretation message
          Text(
            card.description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              height: 1.45,
              color: Color(0xFFB3B8D4),
            ),
          ),

          const SizedBox(height: 14),

          // Network live quote container
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF141526),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0x338A95D6), width: 1),
            ),
            child: Row(
              children: <Widget>[
                const Icon(
                  Icons.wifi_tethering,
                  size: 18,
                  color: Color(0xFF8A95D6),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: isLoadingAdvice
                      ? const SizedBox(
                          height: 18,
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xFFD6D0FA),
                              ),
                            ),
                          ),
                        )
                      : Text(
                          networkAdvice != null
                              ? '온라인 조언: "${networkAdvice!.advice}"'
                              : '네트워크 조언을 불러오는 중...',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFFCBD0EE),
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                ),
                if (!isLoadingAdvice)
                  IconButton(
                    icon: const Icon(Icons.refresh, size: 18),
                    color: const Color(0xFF8A95D6),
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    onPressed: onRefreshAdvice,
                    tooltip: '네트워크 조언 다시 가져오기',
                  ),
              ],
            ),
          ),

          const SizedBox(height: 18),
          // Save action button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: onSave,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD6D0FA),
                foregroundColor: const Color(0xFF1B1B33),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              icon: const Icon(Icons.bookmark_border, size: 20),
              label: const Text(
                '오늘의 기록에 저장',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
