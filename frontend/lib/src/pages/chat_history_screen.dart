import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../services/chat_api_service.dart';
import '../theme/colors.dart';

class ChatHistoryScreen extends StatefulWidget {
  const ChatHistoryScreen({super.key});

  @override
  State<ChatHistoryScreen> createState() => _ChatHistoryScreenState();
}

class _ChatHistoryScreenState extends State<ChatHistoryScreen> {
  final _chatApi = const ChatApiService();
  late final Future<List<ChatConversationSummary>> _conversations;

  @override
  void initState() {
    super.initState();
    _conversations = _chatApi.listConversations();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: SaharaColors.background,
        appBar: AppBar(
          title: const Text('Chat History'),
          backgroundColor: SaharaColors.surface,
          foregroundColor: SaharaColors.neutral,
        ),
        body: FutureBuilder<List<ChatConversationSummary>>(
          future: _conversations,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return const Center(
                child: Text('Unable to load chat history. Please try again.'),
              );
            }
            final conversations = snapshot.data ?? const [];
            if (conversations.isEmpty) {
              return const Center(child: Text('No saved conversations yet.'));
            }
            return ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: conversations.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final conversation = conversations[index];
                final userMessages = conversation.messages
                    .where((message) => message.isUser)
                    .toList();
                final preview = userMessages.isEmpty
                    ? null
                    : userMessages.first.content;
                return Material(
                  color: SaharaColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: const Icon(
                      Icons.chat_bubble_outline_rounded,
                      color: SaharaColors.primary,
                    ),
                    title: Text(
                      preview ?? 'Conversation',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      conversation.updatedAt == null
                          ? ''
                          : DateFormat('MMM d, h:mm a')
                              .format(conversation.updatedAt!.toLocal()),
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(context).pop(conversation.id),
                  ),
                );
              },
            );
          },
        ),
      );
}
