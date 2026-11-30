import 'dart:async';
import 'dart:convert';
import 'dart:io';

/// Data model representing an inspirational fortune advice fetched from network.
class NetworkAdvice {
  /// Creates a [NetworkAdvice] instance.
  const NetworkAdvice({
    required this.advice,
    required this.author,
    this.isFallback = false,
  });

  /// The advice or fortune message.
  final String advice;

  /// Author or source.
  final String author;

  /// True if fetched from fallback or offline cache.
  final bool isFallback;

  /// Creates a [NetworkAdvice] from JSON map.
  factory NetworkAdvice.fromJson(Map<String, dynamic> json) {
    return NetworkAdvice(
      advice: json['content'] as String? ?? json['advice'] as String? ?? '',
      author: json['author'] as String? ?? '오늘의 지혜',
      isFallback: false,
    );
  }
}

/// Service class responsible for network communications.
class FortuneNetworkService {
  /// Creates a [FortuneNetworkService].
  const FortuneNetworkService({this.client});

  /// Optional injected [HttpClient] for testing or custom configuration.
  final HttpClient? client;

  static const List<NetworkAdvice> _fallbackAdvices = <NetworkAdvice>[
    NetworkAdvice(
      advice: '행운은 마음의 평온함에서 시작됩니다.',
      author: '타로 오라클',
      isFallback: true,
    ),
    NetworkAdvice(
      advice: '새로운 기회는 용기 있는 걸음 뒤에 찾아옵니다.',
      author: '타로 오라클',
      isFallback: true,
    ),
    NetworkAdvice(
      advice: '오늘 당신이 만나는 모든 순간에 긍정을 심어보세요.',
      author: '타로 오라클',
      isFallback: true,
    ),
  ];

  /// Fetches an inspiring daily advice quote over HTTP.
  Future<NetworkAdvice> fetchDailyAdvice() async {
    final HttpClient httpClient = client ?? HttpClient();
    httpClient.connectionTimeout = const Duration(seconds: 4);

    try {
      final Uri uri = Uri.parse('https://api.adviceslip.com/advice');
      final HttpClientRequest request = await httpClient.getUrl(uri);
      final HttpClientResponse response = await request.close().timeout(
        const Duration(seconds: 4),
      );

      if (response.statusCode == HttpStatus.ok) {
        final String body = await response.transform(utf8.decoder).join();
        final Map<String, dynamic> data = jsonDecode(body) as Map<String, dynamic>;
        final Map<String, dynamic>? slip = data['slip'] as Map<String, dynamic>?;
        if (slip != null && slip['advice'] != null) {
          return NetworkAdvice(
            advice: slip['advice'] as String,
            author: 'Daily Oracle API',
          );
        }
      }
    } catch (_) {
      // Fallback gracefully on timeout or offline mode
    } finally {
      if (client == null) {
        httpClient.close();
      }
    }

    // Return a random warm fallback advice if network fails
    final int index = DateTime.now().second % _fallbackAdvices.length;
    return _fallbackAdvices[index];
  }
}
