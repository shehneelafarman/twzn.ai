class AiChatMessageModel {
  final String id;
  final String userId;
  final String role; // user | assistant | system
  final String content;
  final Map<String, dynamic>? contextData;
  final int? tokensUsed;
  final String? modelVersion;
  final DateTime createdAt;

  AiChatMessageModel({
    required this.id,
    required this.userId,
    required this.role,
    required this.content,
    this.contextData,
    this.tokensUsed,
    this.modelVersion,
    required this.createdAt,
  });
}
