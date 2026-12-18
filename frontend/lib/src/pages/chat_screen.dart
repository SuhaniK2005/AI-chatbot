import 'package:flutter/material.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_recognition_error.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';

import '../../l10n/app_localizations.dart';
import 'chat_history_screen.dart';
import '../routing/routes.dart';
import '../services/chat_api_service.dart';
import '../state/app_preferences.dart';
import '../state/chat_session.dart';
import '../theme/colors.dart';
import '../widgets/sahara_logo.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final _chatApi = const ChatApiService();
  final _tts = FlutterTts();
  final _speechToText = SpeechToText();
  bool _isSending = false;
  bool _isListening = false;
  ChatMessageData? _speakingMessage;
  int _speechRequest = 0;
  int _listeningRequest = 0;

  @override
  void dispose() {
    _speechRequest++;
    _listeningRequest++;
    _tts.stop();
    _speechToText.stop();
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _toggleListenAloud(ChatMessageData message) async {
    if (identical(_speakingMessage, message)) {
      await _stopSpeaking();
      return;
    }

    final text = _plainTextFromMarkdown(message.content);
    if (text.isEmpty) return;

    await _stopListening();
    if (!mounted) return;
    final speechRequest = ++_speechRequest;

    try {
      await _tts.awaitSpeakCompletion(true);
      await _tts.stop();
      if (!mounted || speechRequest != _speechRequest) return;

      final preferences = AppPreferencesScope.of(context);
      setState(() => _speakingMessage = message);
      final preferredLanguage = _ttsLanguageFor(preferences.locale);
      final languageAvailable =
          await _tts.isLanguageAvailable(preferredLanguage);
      await _tts.setLanguage(
        languageAvailable == 1 ? preferredLanguage : 'en-IN',
      );
      await _tts.setSpeechRate(
        preferences.voiceReadingSpeed == VoiceReadingSpeed.slowAndClear
            ? 0.35
            : 0.5,
      );
      if (!mounted || speechRequest != _speechRequest) return;

      await _tts.speak(text);
    } catch (_) {
      // Device TTS availability varies by platform and installed voices.
    } finally {
      if (mounted && speechRequest == _speechRequest) {
        setState(() => _speakingMessage = null);
      }
    }
  }

  Future<void> _stopSpeaking() async {
    _speechRequest++;
    if (mounted) setState(() => _speakingMessage = null);
    await _tts.stop();
  }

  Future<void> _toggleSpeechRecognition() async {
    if (_isListening) {
      await _stopListening();
      return;
    }

    await _stopSpeaking();
    if (!mounted) return;

    final listeningRequest = ++_listeningRequest;
    try {
      final isAvailable = await _speechToText.initialize(
        onStatus: _handleSpeechStatus,
        onError: _handleSpeechError,
        options: [
          SpeechToText.androidIntentLookup,
          SpeechToText.androidNoBluetooth,
        ],
      );
      debugPrint('SPEECH AVAILABLE: $isAvailable');
      if (!mounted || listeningRequest != _listeningRequest || !isAvailable) {
        if (!isAvailable) {
          debugPrint(
            'SPEECH INITIALIZATION FAILED: permission denied or no recognizer available.',
          );
        }
        return;
      }
    } catch (error) {
      debugPrint('SPEECH INITIALIZATION ERROR: $error');
      return;
    }

    String? localeId;
    final appLanguageCode = Localizations.localeOf(context).languageCode;
    try {
      localeId = await _speechRecognitionLocaleFor(appLanguageCode);
    } catch (error) {
      debugPrint('SPEECH LOCALE ERROR: $error');
    }
    if (!mounted || listeningRequest != _listeningRequest) return;
    if (localeId == null) return;
    debugPrint('SPEECH LOCALE: $localeId');

    try {
      setState(() => _isListening = true);
      await _speechToText.listen(
        onResult: _handleSpeechResult,
        listenOptions: SpeechListenOptions(
          localeId: localeId,
          partialResults: true,
        ),
      );
    } catch (error) {
      debugPrint('SPEECH LISTEN ERROR: $error');
      if (mounted) setState(() => _isListening = false);
    }
  }

  Future<void> _stopListening() async {
    _listeningRequest++;
    if (mounted && _isListening) setState(() => _isListening = false);
    await _speechToText.stop();
  }

  Future<void> _stopVoiceFeatures() async {
    await _stopListening();
    await _stopSpeaking();
  }

  void _handleSpeechStatus(String status) {
    debugPrint('SPEECH STATUS: $status');
    if (!mounted || !_isListening) return;
    if (status == 'done' || status == 'notListening') {
      setState(() => _isListening = false);
    }
  }

  void _handleSpeechError(SpeechRecognitionError error) {
    debugPrint('SPEECH ERROR: $error');
    if (mounted && _isListening) setState(() => _isListening = false);
  }

  void _handleSpeechResult(SpeechRecognitionResult result) {
    if (!mounted) return;
    debugPrint(
      'SPEECH RESULT: ${result.recognizedWords} (final: ${result.finalResult})',
    );
    _messageController.value = TextEditingValue(
      text: result.recognizedWords,
      selection: TextSelection.collapsed(offset: result.recognizedWords.length),
    );
    if (result.finalResult && _isListening) _stopListening();
  }

  Future<String?> _speechRecognitionLocaleFor(String languageCode) async {
    final availableLocales = await _speechToText.locales();
    debugPrint(
      'AVAILABLE SPEECH LOCALES: '
      '${availableLocales.map((candidate) => candidate.localeId).join(', ')}',
    );
    final normalizedLanguageCode = languageCode.toLowerCase();
    final languageMatches = availableLocales.where((candidate) {
      final normalizedLocale =
          candidate.localeId.replaceAll('_', '-').toLowerCase();
      return normalizedLocale == normalizedLanguageCode ||
          normalizedLocale.startsWith('$normalizedLanguageCode-');
    }).toList();

    if (languageMatches.isEmpty) {
      switch (normalizedLanguageCode) {
        case 'hi':
          debugPrint('Hindi speech recognition locale unavailable');
        case 'mr':
          debugPrint('Marathi speech recognition locale unavailable');
        default:
          debugPrint('English speech recognition locale unavailable');
      }
      return null;
    }

    if (normalizedLanguageCode == 'en') {
      final indianEnglish = languageMatches.where(
        (candidate) => candidate.localeId.replaceAll('_', '-').toLowerCase() ==
            'en-in',
      );
      if (indianEnglish.isNotEmpty) return indianEnglish.first.localeId;
    }

    final preferredLocale = switch (normalizedLanguageCode) {
      'hi' => 'hi-in',
      'mr' => 'mr-in',
      _ => 'en-in',
    };
    final regionalMatch = languageMatches.where(
      (candidate) => candidate.localeId.replaceAll('_', '-').toLowerCase() ==
          preferredLocale,
    );
    return regionalMatch.isNotEmpty
        ? regionalMatch.first.localeId
        : languageMatches.first.localeId;
  }

  String _ttsLanguageFor(Locale locale) {
    switch (locale.languageCode) {
      case 'hi':
        return 'hi-IN';
      case 'mr':
        return 'mr-IN';
      default:
        return 'en-IN';
    }
  }

  Future<void> _sendMessage([String? suggestedMessage]) async {
    if (_isSending) return;

    final message = (suggestedMessage ?? _messageController.text).trim();
    if (message.isEmpty) return;

    setState(() {
      chatSession.messages.add(ChatMessageData(role: 'user', content: message));
      if (suggestedMessage == null) _messageController.clear();
      _isSending = true;
    });
    _scrollToLatestMessage();

    try {
      final reply = await _chatApi.sendMessage(
        message,
        conversationId: chatSession.conversationId,
      );
      if (!mounted) return;
      setState(() {
        chatSession.conversationId = reply.conversationId;
        chatSession.messages.add(ChatMessageData(
          role: 'assistant',
          content: reply.reply,
        ));
      });
    } catch (e, stackTrace) {
      debugPrint('CHAT SEND ERROR: $e');
      debugPrintStack(stackTrace: stackTrace);
      if (!mounted) return;
      setState(() => chatSession.messages.add(const ChatMessageData(
            role: 'assistant',
            content: "Sorry, I couldn't connect right now. Please try again.",
          )));
    } finally {
      if (mounted) {
        setState(() => _isSending = false);
        _scrollToLatestMessage();
      }
    }
  }

  void _scrollToLatestMessage() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  void _newChat() {
    if (_isSending) return;
    _stopVoiceFeatures();
    setState(chatSession.clear);
  }

  Future<void> _openHistory() async {
    if (_isSending) return;
    await _stopVoiceFeatures();
    if (!mounted) return;
    final conversationId = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const ChatHistoryScreen()),
    );
    if (conversationId == null || !mounted) return;

    try {
      final conversation = await _chatApi.getConversation(conversationId);
      if (!mounted) return;
      setState(() => chatSession.load(conversation));
      _scrollToLatestMessage();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Unable to open that conversation.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final keyboardIsVisible = MediaQuery.viewInsetsOf(context).bottom > 0;
    return Scaffold(
      backgroundColor: SaharaColors.background,
      bottomNavigationBar: keyboardIsVisible
          ? null
          : _ChatDock(onLeaveChat: _stopVoiceFeatures),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
              controller: _scrollController,
              padding: const EdgeInsets.only(bottom: 184),
              child: Column(
                children: [
                  _ChatHeader(t: t, onNewChat: _newChat, onHistory: _openHistory),
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 760),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Align(
                              child: _TimePill(label: t.todayTime('10:15 AM')),
                            ),
                            for (final message in chatSession.messages) ...[
                              const SizedBox(height: 24),
                              if (message.isUser)
                                _UserMessage(
                                  message: message.content,
                                  label: t.chatYou,
                                )
                              else
                                _AssistantCard(
                                  response: ChatAssistantResponse(
                                    title: t.saharaCompanion,
                                    message: message.content,
                                    listenLabel: t.listenAloud,
                                  ),
                                  onListenAloud: () => _toggleListenAloud(message),
                                ),
                            ],
                            if (_isSending) ...[
                              const SizedBox(height: 16),
                              const _ThinkingIndicator(),
                            ],
                            const SizedBox(height: 26),
                            _Suggestions(
                              t: t,
                              onSelected: _sendMessage,
                              isSending: _isSending,
                            ),
                            const SizedBox(height: 28),
                            _ChatComposer(
                              t: t,
                              controller: _messageController,
                              onSend: _sendMessage,
                              onTapToSpeak: _toggleSpeechRecognition,
                              isSending: _isSending,
                              isListening: _isListening,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
      ),
    );
  }
}

/// Produces a spoken version of an assistant response without Markdown syntax.
String _plainTextFromMarkdown(String markdown) => markdown
    .replaceAll(RegExp(r'```[\s\S]*?```'), ' ')
    .replaceAll(RegExp(r'!\[([^\]]*)\]\([^)]+\)'), r'$1')
    .replaceAll(RegExp(r'\[([^\]]+)\]\([^)]+\)'), r'$1')
    .replaceAll(RegExp(r'`([^`]*)`'), r'$1')
    .replaceAll(RegExp(r'^\s{0,3}#{1,6}\s*', multiLine: true), '')
    .replaceAll(RegExp(r'^\s{0,3}>\s?', multiLine: true), '')
    .replaceAll(RegExp(r'^\s{0,3}[-*+]\s+', multiLine: true), '')
    .replaceAll(RegExp(r'^\s{0,3}\d+[.)]\s+', multiLine: true), '')
    .replaceAll(RegExp(r'(\*{1,3}|_{1,3}|~~)'), '')
    .replaceAll(RegExp(r'[ \t]{2,}'), ' ')
    .replaceAll(RegExp(r'\n{3,}'), '\n\n')
    .trim();

class _ThinkingIndicator extends StatelessWidget {
  const _ThinkingIndicator();

  @override
  Widget build(BuildContext context) => Semantics(
        liveRegion: true,
        label: 'Sahara is thinking...',
        child: Row(
          children: [
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
            const SizedBox(width: 10),
            Text(
              'Sahara is thinking...',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: SaharaColors.neutralMuted,
                  ),
            ),
          ],
        ),
      );
}

class _ChatHeader extends StatelessWidget {
  const _ChatHeader({
    required this.t,
    required this.onNewChat,
    required this.onHistory,
  });

  final AppLocalizations t;
  final VoidCallback onNewChat;
  final VoidCallback onHistory;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.fromLTRB(20, 6, 20, 6),
        decoration: BoxDecoration(
          color: SaharaColors.surface,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .06),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Row(
              children: [
                const SaharaLogo(size: 50, placeholderLabel: false),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    t.chat,
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                          color: SaharaColors.neutral,
                        ),
                  ),
                ),
                IconButton(
                  tooltip: 'New Chat',
                  onPressed: onNewChat,
                  icon: const Icon(Icons.add_rounded),
                ),
                IconButton(
                  tooltip: 'Chat History',
                  onPressed: onHistory,
                  icon: const Icon(Icons.history_rounded),
                ),
              ],
            ),
          ),
        ),
      );
}

class _TimePill extends StatelessWidget {
  const _TimePill({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFF0EDEE),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label.toUpperCase(),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: SaharaColors.neutralMuted,
                fontWeight: FontWeight.w800,
              ),
        ),
      );
}

class _UserMessage extends StatelessWidget {
  const _UserMessage({required this.message, required this.label});
  final String message;
  final String label;

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.centerRight,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 510),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      color: SaharaColors.neutralMuted,
                    ),
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.all(22),
                decoration: const BoxDecoration(
                  color: SaharaColors.primaryDark,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(8),
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Text(
                  message,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: SaharaColors.surface,
                        height: 1.42,
                        fontWeight: FontWeight.w400,
                      ),
                ),
              ),
            ],
          ),
        ),
      );
}

/// Display model for future AI content. Except for [message], each response
/// section is optional so a response does not need to be a help article.
class ChatAssistantResponse {
  const ChatAssistantResponse({
    required this.title,
    required this.message,
    this.steps,
    this.safetyNote,
    this.action,
    this.listenLabel,
  });

  final String title;
  final String message;
  final ChatResponseSteps? steps;
  final String? safetyNote;
  final ChatResponseAction? action;
  final String? listenLabel;
}

class ChatResponseSteps {
  const ChatResponseSteps({required this.title, required this.items});

  final String title;
  final List<String> items;
}

class ChatResponseAction {
  const ChatResponseAction({required this.label, required this.icon});

  final String label;
  final IconData icon;
}

class _AssistantCard extends StatelessWidget {
  const _AssistantCard({
    required this.response,
    required this.onListenAloud,
  });
  final ChatAssistantResponse response;
  final VoidCallback onListenAloud;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: SaharaColors.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .04),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: const BoxDecoration(
                  color: Color(0xFFA6F1CE),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.auto_awesome_rounded,
                    color: SaharaColors.secondary, size: 26),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(response.title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: SaharaColors.neutral,
                      fontWeight: FontWeight.w800,
                    )),
              ),
            ],
          ),
          const SizedBox(height: 16),
          MarkdownBody(
            data: response.message,
            styleSheet: MarkdownStyleSheet(
              p: theme.textTheme.titleLarge?.copyWith(
                color: SaharaColors.neutral,
                height: 1.48,
                fontWeight: FontWeight.w400,
              ),
              strong: theme.textTheme.titleLarge?.copyWith(
                color: SaharaColors.neutral,
                height: 1.48,
                fontWeight: FontWeight.w800,
              ),
              em: theme.textTheme.titleLarge?.copyWith(
                color: SaharaColors.neutral,
                height: 1.48,
                fontStyle: FontStyle.italic,
              ),
              listBullet: theme.textTheme.titleLarge?.copyWith(
                color: SaharaColors.neutral,
                height: 1.48,
              ),
              blockSpacing: 12,
              listIndent: 24,
              pPadding: const EdgeInsets.only(bottom: 12),
            ),
          ),
          if (response.steps != null) ...[
            const SizedBox(height: 16),
            _StepsPanel(steps: response.steps!),
          ],
          if (response.safetyNote != null) ...[
            const SizedBox(height: 14),
            _SafetyNote(text: response.safetyNote!),
          ],
          if (response.action != null) ...[
            const SizedBox(height: 14),
            _ResponseActionButton(
              icon: response.action!.icon,
              label: response.action!.label,
              background: SaharaColors.primaryDark,
              foreground: SaharaColors.surface,
            ),
          ],
          if (response.listenLabel != null) ...[
            const SizedBox(height: 12),
            _ResponseActionButton(
              icon: Icons.volume_up_rounded,
              label: response.listenLabel!,
              trailingIcon: Icons.play_circle_outline_rounded,
              background: const Color(0xFFA6F1CE),
              foreground: SaharaColors.secondary,
              onPressed: onListenAloud,
            ),
          ],
        ],
      ),
    );
  }
}

class _StepsPanel extends StatelessWidget {
  const _StepsPanel({required this.steps});
  final ChatResponseSteps steps;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(steps.title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: SaharaColors.neutral,
                    fontWeight: FontWeight.w800,
                  )),
          const SizedBox(height: 10),
          for (var index = 0; index < steps.items.length; index++) ...[
            _Step(number: '${index + 1}', text: steps.items[index]),
            if (index < steps.items.length - 1) const SizedBox(height: 7),
          ],
        ],
      );
}

class _Step extends StatelessWidget {
  const _Step({required this.number, required this.text});
  final String number;
  final String text;

  @override
  Widget build(BuildContext context) => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('$number.',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: SaharaColors.primary,
                    fontWeight: FontWeight.w800,
                  )),
          const SizedBox(width: 7),
          Expanded(
            child: Text(text,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: SaharaColors.neutral,
                      height: 1.4,
                    )),
          ),
        ],
      );
}

class _SafetyNote extends StatelessWidget {
  const _SafetyNote({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFF0EDEE),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(children: [
          const Icon(Icons.verified_user_outlined,
              color: SaharaColors.primary, size: 23),
          const SizedBox(width: 9),
          Expanded(
            child: Text(text,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: SaharaColors.neutralMuted,
                      height: 1.25,
                    )),
          ),
        ]),
      );
}

class _ResponseActionButton extends StatelessWidget {
  const _ResponseActionButton({
    required this.icon,
    required this.label,
    required this.background,
    required this.foreground,
    this.onPressed,
    this.trailingIcon,
  });
  final IconData icon;
  final IconData? trailingIcon;
  final String label;
  final Color background;
  final Color foreground;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 62,
        child: FilledButton(
          onPressed: onPressed ?? () {},
          style: FilledButton.styleFrom(
            backgroundColor: background,
            foregroundColor: foreground,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: Row(children: [
            Icon(icon, size: 27),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: foreground,
                        fontWeight: FontWeight.w800,
                      )),
            ),
            if (trailingIcon != null) Icon(trailingIcon, size: 28),
          ]),
        ),
      );
}

class _Suggestions extends StatelessWidget {
  const _Suggestions({
    required this.t,
    required this.onSelected,
    required this.isSending,
  });

  final AppLocalizations t;
  final Future<void> Function(String message) onSelected;
  final bool isSending;

  @override
  Widget build(BuildContext context) {
    final suggestions = [
      t.chatSuggestionOne,
      t.chatSuggestionTwo,
      t.chatSuggestionThree
    ];
    const messages = [
      'What services can Sahara help me with?',
      'Explain how Sahara can help me.',
      'Give me important safety tips for using digital services.',
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        const Icon(Icons.auto_awesome_outlined,
            color: SaharaColors.neutralMuted, size: 21),
        const SizedBox(width: 8),
        Text(t.suggestedActions,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: SaharaColors.neutralMuted,
                  fontWeight: FontWeight.w800,
                )),
      ]),
      const SizedBox(height: 10),
      SizedBox(
        height: 48,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: suggestions.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, index) => ActionChip(
            onPressed: isSending ? null : () => onSelected(messages[index]),
            backgroundColor: const Color(0xFFECE9EA),
            side: BorderSide.none,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
            label: Text(suggestions[index],
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: SaharaColors.neutral,
                      fontWeight: FontWeight.w700,
                    )),
          ),
        ),
      ),
    ]);
  }
}

class _ChatComposer extends StatelessWidget {
  const _ChatComposer({
    required this.t,
    required this.controller,
    required this.onSend,
    required this.onTapToSpeak,
    required this.isSending,
    required this.isListening,
  });
  final AppLocalizations t;
  final TextEditingController controller;
  final Future<void> Function() onSend;
  final Future<void> Function() onTapToSpeak;
  final bool isSending;
  final bool isListening;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.fromLTRB(26, 28, 26, 26),
        decoration: BoxDecoration(
          color: SaharaColors.surface,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .10),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(children: [
          Material(
            color: isListening ? SaharaColors.primary : SaharaColors.primaryDark,
            shape: const CircleBorder(),
            elevation: 4,
            child: InkWell(
              onTap: isSending ? null : onTapToSpeak,
              customBorder: const CircleBorder(),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Icon(isListening ? Icons.mic_rounded : Icons.mic_none_rounded,
                    color: SaharaColors.surface, size: 40),
              ),
            ),
          ),
          const SizedBox(height: 13),
          Text(t.tapToSpeak,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: SaharaColors.primary,
                  )),
          const SizedBox(height: 2),
          Text(t.speakSlowly,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: SaharaColors.neutralMuted,
                  )),
          const SizedBox(height: 24),
          Row(children: [
            Expanded(
              child: TextField(
                controller: controller,
                enabled: !isSending,
                minLines: 1,
                maxLines: 4,
                onSubmitted: (_) => onSend(),
                decoration: InputDecoration(
                  hintText: t.typeYourQuestion,
                  hintStyle: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: SaharaColors.neutralMuted,
                  fontWeight: FontWeight.w400,
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF5F2F2),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(13),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 14),
                ),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 58,
              height: 58,
              child: FilledButton(
                onPressed: isSending ? null : onSend,
                style: FilledButton.styleFrom(
                  padding: EdgeInsets.zero,
                  backgroundColor: SaharaColors.primaryDark,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: Semantics(
                  label: t.send,
                  button: true,
                  child: const Icon(Icons.send_rounded, size: 28),
                ),
              ),
            ),
          ]),
        ]),
      );
}

/// Kept identical to the existing Home and Settings floating dock.
class _ChatDock extends StatelessWidget {
  const _ChatDock({required this.onLeaveChat});

  final Future<void> Function() onLeaveChat;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Align(
            alignment: Alignment.bottomCenter,
            heightFactor: 1,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: SaharaColors.surface,
                borderRadius: BorderRadius.circular(36),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withValues(alpha: .12),
                      blurRadius: 24,
                      offset: const Offset(0, 10))
                ],
              ),
              child: Row(children: [
                Expanded(
                    child: _DockItem(
                        label: t.home,
                        icon: Icons.home_outlined,
                        onTap: () async {
                          await onLeaveChat();
                          if (context.mounted) {
                            Navigator.of(context)
                                .pushReplacementNamed(SaharaRoutes.home);
                          }
                        })),
                Expanded(
                    child: _DockItem(
                        label: t.chat,
                        icon: Icons.chat_bubble_outline_rounded,
                        onTap: () {},
                        selected: true)),
                Expanded(
                    child: _DockItem(
                        label: t.settings,
                        icon: Icons.settings_outlined,
                        onTap: () async {
                          await onLeaveChat();
                          if (context.mounted) {
                            Navigator.of(context)
                                .pushReplacementNamed(SaharaRoutes.settings);
                          }
                        })),
              ]),
            ),
            ),
          ),
        ),
    );
  }
}

class _DockItem extends StatelessWidget {
  const _DockItem(
      {required this.label,
      required this.icon,
      required this.onTap,
      this.selected = false});
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final foreground =
        selected ? SaharaColors.surface : SaharaColors.neutralMuted;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(32),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
          decoration: BoxDecoration(
              color: selected ? SaharaColors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(32)),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(icon, size: 24, color: foreground),
              const SizedBox(width: 7),
              Text(label,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: foreground, fontWeight: FontWeight.w800)),
            ]),
          ),
        ),
      ),
    );
  }
}
