import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class ChatApiService {
  const ChatApiService();

  /// Local backend URL for Flutter Web/Chrome. Change this one value for
  /// Android or another deployment environment.
  static const String _chatEndpoint = 'http://localhost:5000/api/chat';

  Future<ChatReply> sendMessage(
    String message, {
    String? conversationId,
  }) async {
    debugPrint('CHAT API URL: $_chatEndpoint');
    final response = await http
        .post(
          Uri.parse(_chatEndpoint),
          headers: await _headers(),
          body: jsonEncode({
            'message': message,
            if (conversationId != null) 'conversationId': conversationId,
          }),
        )
        .timeout(const Duration(seconds: 30));

    debugPrint('CHAT API STATUS: ${response.statusCode}');
    debugPrint('CHAT API RESPONSE: ${response.body}');

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw const ChatApiException();
    }

    final body = jsonDecode(response.body);
    if (body is! Map ||
        body['reply'] is! String ||
        body['conversationId'] is! String ||
        (body['reply'] as String).trim().isEmpty) {
      throw const ChatApiException();
    }

    return ChatReply(
      conversationId: body['conversationId'] as String,
      reply: (body['reply'] as String).trim(),
    );
  }

  Future<List<ChatConversationSummary>> listConversations() async {
    final response = await http
        .get(Uri.parse(_chatEndpoint), headers: await _headers())
        .timeout(const Duration(seconds: 30));
    final body = _readBody(response);
    if (body['conversations'] is! List) throw const ChatApiException();

    return (body['conversations'] as List)
        .whereType<Map>()
        .map((conversation) => ChatConversationSummary.fromJson(conversation))
        .toList();
  }

  Future<ChatConversation> getConversation(String conversationId) async {
    final response = await http
        .get(
          Uri.parse('$_chatEndpoint/$conversationId'),
          headers: await _headers(),
        )
        .timeout(const Duration(seconds: 30));
    final body = _readBody(response);
    if (body['conversation'] is! Map) throw const ChatApiException();
    return ChatConversation.fromJson(body['conversation'] as Map);
  }

  Future<Map<String, String>> _headers() async {
    final user = FirebaseAuth.instance.currentUser;
    final token = await user?.getIdToken();
    if (token == null) throw const ChatApiException();

    return {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };
  }

  Map<String, dynamic> _readBody(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw const ChatApiException();
    }

    final body = jsonDecode(response.body);
    if (body is! Map) throw const ChatApiException();
    return Map<String, dynamic>.from(body);
  }
}

class ChatApiException implements Exception {
  const ChatApiException();
}

class ChatReply {
  const ChatReply({required this.conversationId, required this.reply});

  final String conversationId;
  final String reply;
}

class ChatMessageData {
  const ChatMessageData({required this.role, required this.content});

  final String role;
  final String content;

  bool get isUser => role == 'user';

  factory ChatMessageData.fromJson(Map json) => ChatMessageData(
        role: json['role'] as String? ?? '',
        content: json['content'] as String? ?? '',
      );
}

class ChatConversationSummary {
  const ChatConversationSummary({
    required this.id,
    required this.messages,
    required this.updatedAt,
  });

  final String id;
  final List<ChatMessageData> messages;
  final DateTime? updatedAt;

  factory ChatConversationSummary.fromJson(Map json) => ChatConversationSummary(
        id: json['_id'] as String? ?? '',
        messages: (json['messages'] as List? ?? const [])
            .whereType<Map>()
            .map(ChatMessageData.fromJson)
            .toList(),
        updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? ''),
      );
}

class ChatConversation extends ChatConversationSummary {
  const ChatConversation({
    required super.id,
    required super.messages,
    required super.updatedAt,
  });

  factory ChatConversation.fromJson(Map json) => ChatConversation(
        id: json['_id'] as String? ?? '',
        messages: (json['messages'] as List? ?? const [])
            .whereType<Map>()
            .map(ChatMessageData.fromJson)
            .toList(),
        updatedAt: DateTime.tryParse(json['updatedAt'] as String? ?? ''),
      );
}
