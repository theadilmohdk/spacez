import 'package:flutter/material.dart';
import 'package:peace_radio/common/helper/app_formatter.dart';

enum NotificationType { text, youtube, audio, image }

class NotificationModel {
  final String id;
  final String title;
  final String body;
  final DateTime sentTime;
  final NotificationType type;
  final String? mediaUrl;
  final String? thumbnailUrl;

  NotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.sentTime,
    required this.type,
    this.mediaUrl,
    this.thumbnailUrl,
  });
}

class NotificationCard extends StatefulWidget {
  final NotificationModel notification;
  final VoidCallback? onTap;
  final Function(NotificationModel)? onMediaAction;

  const NotificationCard({
    super.key,
    required this.notification,
    this.onTap,
    this.onMediaAction,
  });

  @override
  State<NotificationCard> createState() => _NotificationCardState();
}

class _NotificationCardState extends State<NotificationCard> {
  bool isPlaying = false;

  Widget _buildNotificationIcon() {
    switch (widget.notification.type) {
      case NotificationType.youtube:
        return Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.red.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(
            Icons.play_circle_fill,
            color: Colors.red,
            size: 20,
          ),
        );
      case NotificationType.audio:
        return Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.orange.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(Icons.audiotrack, color: Colors.orange, size: 20),
        );
      case NotificationType.image:
        return Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.green.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(Icons.image, color: Colors.green, size: 20),
        );
      default:
        return Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.blue.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(Icons.notifications, color: Colors.blue, size: 20),
        );
    }
  }

  Widget _buildActionButton() {
    switch (widget.notification.type) {
      case NotificationType.youtube:
        return ElevatedButton.icon(
          onPressed: () => _launchYouTube(),
          icon: const Icon(Icons.play_arrow, size: 18),
          label: const Text('Play Video'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
        );
      case NotificationType.audio:
        return ElevatedButton.icon(
          onPressed: () => _toggleAudio(),
          icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow, size: 18),
          label: Text(isPlaying ? 'Pause' : 'Play Audio'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
        );
      case NotificationType.image:
        return ElevatedButton.icon(
          onPressed: () => _showImageDialog(),
          icon: const Icon(Icons.visibility, size: 18),
          label: const Text('View Image'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            elevation: 0,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildMediaPreview() {
    if (widget.notification.type == NotificationType.image &&
        widget.notification.thumbnailUrl != null) {
      return GestureDetector(
        onTap: _showImageDialog,
        child: Container(
          height: 120,
          width: double.infinity,
          margin: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              widget.notification.thumbnailUrl!,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey.shade200,
                  child: const Center(
                    child: Icon(Icons.broken_image, color: Colors.grey),
                  ),
                );
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  color: Colors.grey.shade200,
                  child: const Center(child: CircularProgressIndicator()),
                );
              },
            ),
          ),
        ),
      );
    }
    return const SizedBox.shrink();
  }

  void _launchYouTube() async {
    widget.onMediaAction?.call(widget.notification);
  }

  void _toggleAudio() {
    setState(() {
      isPlaying = !isPlaying;
    });
    widget.onMediaAction?.call(widget.notification);
  }

  void _showImageDialog() {
    if (widget.notification.mediaUrl != null) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: const EdgeInsets.all(20),
            child: Stack(
              children: [
                Center(
                  child: Container(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height * 0.8,
                      maxWidth: MediaQuery.of(context).size.width * 0.9,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Header
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(12),
                              topRight: Radius.circular(12),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  widget.notification.title,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () => Navigator.of(context).pop(),
                                icon: const Icon(Icons.close),
                                padding: EdgeInsets.zero,
                                constraints: const BoxConstraints(),
                              ),
                            ],
                          ),
                        ),
                        // Image
                        Flexible(
                          child: Image.network(
                            widget.notification.mediaUrl!,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 200,
                                color: Colors.grey.shade200,
                                child: const Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.broken_image,
                                        color: Colors.grey,
                                        size: 48,
                                      ),
                                      SizedBox(height: 8),
                                      Text('Failed to load image'),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        // Download button
                        Container(
                          padding: const EdgeInsets.all(16),
                          child: SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: () => _downloadImage(),
                              icon: const Icon(Icons.download),
                              label: const Text('Download Image'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    }
    widget.onMediaAction?.call(widget.notification);
  }

  void _downloadImage() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Image download started...')));
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            offset: const Offset(0, 2),
            blurRadius: 6,
          ),
        ],
      ),
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              children: [
                _buildNotificationIcon(),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.notification.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        AppFormatter.formatTimeLine(
                          widget.notification.sentTime,
                        ),
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton(
                  itemBuilder: (context) {
                    return [
                      const PopupMenuItem(
                        value: 'share',
                        child: Row(
                          spacing: 10,
                          children: [Icon(Icons.share), Text('Share')],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Row(
                          spacing: 10,
                          children: [Icon(Icons.delete), Text('Delete')],
                        ),
                      ),
                    ];
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Body text
            Text(
              widget.notification.body,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
                height: 1.4,
              ),
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),

            // Media preview
            _buildMediaPreview(),

            // Action button
            if (widget.notification.type != NotificationType.text) ...[
              const SizedBox(height: 12),
              Row(children: [_buildActionButton()]),
            ],
          ],
        ),
      ),
    );
  }
}
