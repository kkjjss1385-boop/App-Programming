/// Representation of a single Tarot card and its fortune metadata.
class TarotCard {
  /// Creates a [TarotCard] instance.
  const TarotCard({
    required this.number,
    required this.name,
    required this.direction,
    required this.keywords,
    required this.description,
    required this.cardType,
  });

  /// Roman numeral or title number (e.g. 'XIX').
  final String number;

  /// Card name in Korean (e.g. '태양').
  final String name;

  /// Orientation indicator (e.g. '정방향', '역방향').
  final String direction;

  /// Short keywords representing today's fortune.
  final String keywords;

  /// Detailed warm fortune message for the user.
  final String description;

  /// Enum or type identifier for custom artwork rendering.
  final TarotCardType cardType;
}

/// Identifiers for specific tarot card illustrations.
enum TarotCardType {
  theSun,
  theStar,
  theMoon,
  theFool,
  theMagician,
  wheelOfFortune,
}

/// Predefined list of daily tarot cards.
const List<TarotCard> sampleTarotCards = <TarotCard>[
  TarotCard(
    number: 'XIX',
    name: '태양',
    direction: '정방향',
    keywords: '기쁨 · 활력 · 새로운 시작',
    description: '당신의 빛을 드러내세요. 오늘은 따뜻하고\n마음이 열리는 순간을 따라가 보세요.',
    cardType: TarotCardType.theSun,
  ),
  TarotCard(
    number: 'XVII',
    name: '별',
    direction: '정방향',
    keywords: '희망 · 영감 · 평온함',
    description: '어둠 속에서도 길을 비추는 별처럼,\n당신의 소망이 차분히 피어나는 날입니다.',
    cardType: TarotCardType.theStar,
  ),
  TarotCard(
    number: 'XVIII',
    name: '달',
    direction: '정방향',
    keywords: '직관 · 상상력 · 내면의 소리',
    description: '보이지 않는 감정과 직관에 귀 기울여보세요.\n마음의 파도를 부드럽게 감싸 안아주세요.',
    cardType: TarotCardType.theMoon,
  ),
  TarotCard(
    number: '0',
    name: '바보',
    direction: '정방향',
    keywords: '자유 · 순수 · 새로운 여정',
    description: '두려움 없이 첫 발걸음을 내디뎌 보세요.\n신선한 설렘이 당신을 기다립니다.',
    cardType: TarotCardType.theFool,
  ),
  TarotCard(
    number: 'I',
    name: '마법사',
    direction: '정방향',
    keywords: '창의력 · 자신감 · 실현',
    description: '당신에게는 원하는 것을 이룰 충분한 힘이 있습니다.\n당신의 재능을 마음껏 펼쳐보세요.',
    cardType: TarotCardType.theMagician,
  ),
];
