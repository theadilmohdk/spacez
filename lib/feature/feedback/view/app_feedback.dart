import 'package:flutter/material.dart';
import 'dart:io';

import 'package:peace_radio/feature/feedback/view/program_feedback_screen.dart';

enum MessageType { text, image, audio }

enum MessageSender { user, admin }

class FeedbackMessage {
  final String id;
  final String content;
  final MessageType type;
  final MessageSender sender;
  final DateTime timestamp;
  final String? filePath;
  final Duration? audioDuration;

  FeedbackMessage({
    required this.id,
    required this.content,
    required this.type,
    required this.sender,
    required this.timestamp,
    this.filePath,
    this.audioDuration,
  });
}

class AppFeedbackScreen extends StatefulWidget {
  const AppFeedbackScreen({super.key});

  @override
  State<AppFeedbackScreen> createState() => _AppFeedbackScreenState();
}

class _AppFeedbackScreenState extends State<AppFeedbackScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _messageController = TextEditingController();
  final List<FeedbackMessage> _feedbackMessages = [];
  final List<FeedbackMessage> _liveFeedbackMessages = [];
  final ScrollController _scrollController = ScrollController();
  final FocusNode _messageFocusNode = FocusNode();

  bool _isRecording = false;
  bool _isPlaying = false;
  String? _recordingPath;
  Duration _recordingDuration = Duration.zero;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadSampleData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _messageController.dispose();
    _scrollController.dispose();
    _messageFocusNode.dispose();
    super.dispose();
  }

  void _loadSampleData() {
    _feedbackMessages.addAll([
      FeedbackMessage(
        id: '1',
        content: 'Thank you for your feedback! We appreciate your input.',
        type: MessageType.text,
        sender: MessageSender.admin,
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      FeedbackMessage(
        id: '2',
        content:
            'The app works great, but I have some suggestions for improvement.',
        type: MessageType.text,
        sender: MessageSender.user,
        timestamp: DateTime.now().subtract(const Duration(hours: 1)),
      ),
    ]);

    // Sample live feedback messages
    _liveFeedbackMessages.addAll([
      FeedbackMessage(
        id: '3',
        content: 'Live support is online! How can we help you today?',
        type: MessageType.text,
        sender: MessageSender.admin,
        timestamp: DateTime.now().subtract(const Duration(minutes: 30)),
      ),
    ]);
  }

  List<FeedbackMessage> get _currentMessages =>
      _tabController.index == 0 ? _feedbackMessages : _liveFeedbackMessages;

  void _sendMessage(String content, MessageType type, {String? filePath}) {
    if (content.trim().isEmpty && type == MessageType.text) return;

    final message = FeedbackMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: content,
      type: type,
      sender: MessageSender.user,
      timestamp: DateTime.now(),
      filePath: filePath,
    );

    setState(() {
      if (_tabController.index == 0) {
        _feedbackMessages.add(message);
      } else {
        _liveFeedbackMessages.add(message);
      }
    });

    _messageController.clear();
    _scrollToBottom();

    if (_tabController.index == 1) {
      Future.delayed(const Duration(seconds: 2), () {
        _simulateAdminResponse();
      });
    }
  }

  void _simulateAdminResponse() {
    final responses = [
      'Thank you for your message! We\'ll look into this.',
      'We appreciate your feedback and will get back to you soon.',
      'This is helpful information. We\'ll forward it to our team.',
      'Thanks for reaching out. Is there anything else we can help with?',
    ];

    final response = FeedbackMessage(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      content: responses[DateTime.now().millisecond % responses.length],
      type: MessageType.text,
      sender: MessageSender.admin,
      timestamp: DateTime.now(),
    );

    setState(() {
      _liveFeedbackMessages.add(response);
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _showImageSourceDialog() async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Image Source'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Camera'),
                onTap: () {
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  // Future<void> _startRecording() async {
  //   final permission = await Permission.microphone.request();
  //   if (permission != PermissionStatus.granted) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       const SnackBar(content: Text('Microphone permission is required')),
  //     );
  //     return;
  //   }
  //
  //   final path = '/tmp/audio_${DateTime.now().millisecondsSinceEpoch}.m4a';
  //   await _audioRecorder.start(const RecordConfig(), path: path);
  //
  //   setState(() {
  //     _isRecording = true;
  //     _recordingPath = path;
  //     _recordingDuration = Duration.zero;
  //   });
  //
  //   // Start timer for recording duration
  //   _startRecordingTimer();
  // }

  // void _startRecordingTimer() {
  //   Future.delayed(const Duration(seconds: 1), () {
  //     if (_isRecording) {
  //       setState(() {
  //         _recordingDuration = Duration(seconds: _recordingDuration.inSeconds + 1);
  //       });
  //       _startRecordingTimer();
  //     }
  //   });
  // }
  //
  // Future<void> _stopRecording() async {
  //   await _audioRecorder.stop();
  //
  //   setState(() {
  //     _isRecording = false;
  //   });
  //
  //   if (_recordingPath != null) {
  //     _sendMessage(
  //       'Audio message (${_formatDuration(_recordingDuration)})',
  //       MessageType.audio,
  //       filePath: _recordingPath,
  //     );
  //   }
  // }
  //
  // Future<void> _playAudio(String path) async {
  //   if (_isPlaying) {
  //     await _audioPlayer.stop();
  //     setState(() {
  //       _isPlaying = false;
  //     });
  //   } else {
  //     await _audioPlayer.play(DeviceFileSource(path));
  //     setState(() {
  //       _isPlaying = true;
  //     });
  //
  //     _audioPlayer.onPlayerComplete.listen((_) {
  //       setState(() {
  //         _isPlaying = false;
  //       });
  //     });
  //   }
  // }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String minutes = twoDigits(duration.inMinutes);
    String seconds = twoDigits(duration.inSeconds % 60);
    return '$minutes:$seconds';
  }

  String _formatTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final messageDate = DateTime(
      timestamp.year,
      timestamp.month,
      timestamp.day,
    );

    if (messageDate == today) {
      return '${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}';
    } else {
      return '${timestamp.day}/${timestamp.month} ${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}';
    }
  }

  Widget _buildMessage(FeedbackMessage message) {
    final isUser = message.sender == MessageSender.user;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        child: Column(
          crossAxisAlignment: isUser
              ? CrossAxisAlignment.end
              : CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isUser ? Colors.blue : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(16).copyWith(
                  bottomRight: isUser ? const Radius.circular(4) : null,
                  bottomLeft: !isUser ? const Radius.circular(4) : null,
                ),
              ),
              child: _buildMessageContent(message, isUser),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isUser) ...[
                  const Text('Asif'),
                  const SizedBox(width: 8),
                  const Text('+91 7560988423'),
                  const SizedBox(width: 8),
                ],
                Text(
                  _formatTimestamp(message.timestamp),
                  style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageContent(FeedbackMessage message, bool isUser) {
    switch (message.type) {
      case MessageType.text:
        return Text(
          message.content,
          style: TextStyle(
            color: isUser ? Colors.white : Colors.black87,
            fontSize: 14,
          ),
        );
      case MessageType.image:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (message.filePath != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(
                  File(message.filePath!),
                  width: 200,
                  height: 150,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 200,
                      height: 150,
                      color: Colors.grey.shade300,
                      child: const Center(child: Icon(Icons.broken_image)),
                    );
                  },
                ),
              ),
            const SizedBox(height: 8),
            Text(
              message.content,
              style: TextStyle(
                color: isUser ? Colors.white : Colors.black87,
                fontSize: 12,
              ),
            ),
          ],
        );
      case MessageType.audio:
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Audio playback not implemented yet.'),
                  ),
                );
              },
              icon: Icon(
                _isPlaying ? Icons.pause : Icons.play_arrow,
                color: isUser ? Colors.white : Colors.black87,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              message.content,
              style: TextStyle(
                color: isUser ? Colors.white : Colors.black87,
                fontSize: 14,
              ),
            ),
          ],
        );
    }
  }

  Widget _buildMessageInput() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Image button
            IconButton(
              onPressed: _showImageSourceDialog,
              icon: const Icon(Icons.image, color: Colors.grey),
            ),

            // Audio record button
            GestureDetector(
              onTapDown: (_) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Audio recording not implemented yet.'),
                  ),
                );
              },
              onTapUp: (_) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Audio recording not implemented yet.'),
                  ),
                );
              },
              onTapCancel: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Audio recording not implemented yet.'),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: _isRecording ? Colors.red : Colors.grey.shade200,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _isRecording ? Icons.stop : Icons.mic,
                  color: _isRecording ? Colors.white : Colors.grey[700],
                ),
              ),
            ),

            const SizedBox(width: 8),

            // Text input
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: TextField(
                  controller: _messageController,
                  focusNode: _messageFocusNode,
                  onTapOutside: (event) => _messageFocusNode.unfocus(),
                  decoration: const InputDecoration(
                    hintText: 'Type your message...',
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                  ),
                  maxLines: null,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (text) => _sendMessage(text, MessageType.text),
                ),
              ),
            ),

            const SizedBox(width: 8),

            // Send button
            IconButton(
              onPressed: () =>
                  _sendMessage(_messageController.text, MessageType.text),
              icon: Icon(Icons.send, color: Theme.of(context).primaryColor),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Feedback'),
        bottom: TabBar(
          onTap: (value) => setState(() {}),
          controller: _tabController,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          indicatorColor: Colors.white,
          labelStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          tabs: const [
            Tab(text: 'Feedback'),
            Tab(text: 'Live Feedback'),
          ],
        ),
      ),
      body: Column(
        children: [
          // Recording indicator
          if (_isRecording)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              color: Colors.red,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.fiber_manual_record,
                    color: Colors.white,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    'Recording... ${_formatDuration(_recordingDuration)}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

          // Messages
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                // Feedback tab
                // _buildMessageList(_feedbackMessages),
                const ProgramFeedbackScreen(),
                // Live feedback tab
                _buildMessageList(_liveFeedbackMessages),
              ],
            ),
          ),

          // Message input
          if (_tabController.index == 1) _buildMessageInput(),
        ],
      ),
    );
  }

  Widget _buildMessageList(List<FeedbackMessage> messages) {
    if (messages.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.chat_bubble_outline,
              size: 64,
              color: Colors.grey.shade400,
            ),
            const SizedBox(height: 16),
            Text(
              'No messages yet',
              style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 8),
            Text(
              'Start a conversation!',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: messages.length,
      itemBuilder: (context, index) {
        return _buildMessage(messages[index]);
      },
    );
  }
}
