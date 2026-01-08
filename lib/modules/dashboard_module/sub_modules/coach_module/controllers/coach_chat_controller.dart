import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:uuid/uuid.dart';
import 'package:watchapp/modules/dashboard_module/sub_modules/coach_module/models/ai_chat_message_model.dart';

class CoachChatController extends GetxController {
  final RxList<AiChatMessageModel> messages = <AiChatMessageModel>[].obs;
  final uuid = const Uuid();
  final String userId = '550e8400-e29b-41d4-a716-446655440000';

  late final String openAiApiKey; // ✅ make it late

  @override
  void onInit() {
    super.onInit();
    // ✅ Safe to access dotenv here
    openAiApiKey = dotenv.env['OPENAI_API_KEY'] ?? 'API_KEY not found';
  }

  void sendUserMessage(String text) {
    if (text.trim().isEmpty) return;

    final userMessage = AiChatMessageModel(
      id: uuid.v4(),
      userId: userId,
      role: 'user',
      content: text,
      createdAt: DateTime.now(),
    );

    messages.add(userMessage);
    _sendAiResponse(text);
  }

  Future<void> _sendAiResponse(String userText) async {
    final typingMessage = AiChatMessageModel(
      id: uuid.v4(),
      userId: userId,
      role: 'assistant',
      content: "Typing...",
      createdAt: DateTime.now(),
    );
    messages.add(typingMessage);

    try {
      final response = await http.post(
        Uri.parse('https://api.openai.com/v1/responses'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $openAiApiKey',
        },
        body: jsonEncode({
          "model": "gpt-5-nano",
          "input": userText,
          "store": true,
        }),
      );

      messages.remove(typingMessage);

      if (response.statusCode != 200) {
        final errorData = jsonDecode(response.body);
        throw Exception(
          "OpenAI API error: ${errorData['error']?['message'] ?? 'Unknown error'}",
        );
      }

      final data = jsonDecode(response.body);
      final output = data['output'] as List<dynamic>?;

      final messageOutput = output?.firstWhere(
        (o) => o['type'] == 'message',
        orElse: () => null,
      );

      final aiText = messageOutput != null
          ? (messageOutput['content']?[0]['text'] as String? ??
              "Sorry, I couldn't generate a response.")
          : "Sorry, I couldn't generate a response.";

      final aiMessage = AiChatMessageModel(
        id: uuid.v4(),
        userId: userId,
        role: 'assistant',
        content: aiText,
        contextData: {"user_question": userText},
        tokensUsed: data['usage']?['total_tokens'] ?? aiText.length,
        modelVersion: "gpt-5-nano",
        createdAt: DateTime.now(),
      );

      messages.add(aiMessage);
    } catch (e) {
      print("Error: $e");
      messages.remove(typingMessage);

      final errorMessage = AiChatMessageModel(
        id: uuid.v4(),
        userId: userId,
        role: 'assistant',
        content:
            "Sorry, I couldn't generate a response right now. Please try again.",
        createdAt: DateTime.now(),
      );

      messages.add(errorMessage);
    }
  }
}
