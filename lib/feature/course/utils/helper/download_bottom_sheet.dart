import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_file/open_file.dart';
import 'package:peace_radio/feature/course/core/provider/download_provider.dart';
import 'package:peace_radio/feature/course/core/service/native_helper.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';

class DownloadBottomSheet extends ConsumerWidget {
  final String url;
  final String fileName;

  const DownloadBottomSheet({
    super.key,
    required this.url,
    required this.fileName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(downloadProvider);
    final notifier = ref.read(downloadProvider.notifier);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Downloading $fileName',
              style: const TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20, width: double.maxFinite),

            if (state is DownloadInitial) ...[
              MyButton(
                onTap: () {
                  notifier.downloadFile(url: url, fileName: fileName);
                },
                label: 'Start Download',
                width: 200,
              ),
            ] else if (state is DownloadProgress) ...[
              LinearProgressIndicator(value: state.progress),
              const SizedBox(height: 8),
              Text('${(state.progress * 100).toStringAsFixed(0)}% downloaded'),
            ] else if (state is DownloadSuccess) ...[
              const Icon(Icons.check_circle, color: Colors.green, size: 40),
              const SizedBox(height: 10),
              const Text(
                'Download complete!',
                style: TextStyle(color: Colors.green),
              ),
              const SizedBox(height: 10),
              
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: MyButton(
                      onTap: () => Navigator.pop(context),
                      label: 'Close',
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: MyButton(
                      onTap: () async {
                        try {
                          await OpenFile.open(state.filePath);
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Failed to open: $e')),
                            );
                          }
                        }
                      },
                      label: 'Open',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: MyButton(
                      onTap: () async {
                        final success = await NativeHelper.shareFile(state.filePath);
                        if (!success && context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Failed to share file'),
                            ),
                          );
                        }
                      },
                      label: 'Share',
                      backgroundColor: Colors.blue,
                    ),
                  ),
                ],
              ),
            ] else if (state is DownloadFailure) ...[
              const Icon(Icons.error, color: Colors.red, size: 40),
              const SizedBox(height: 10),
              Text(
                'Error: ${state.error}',
                style: const TextStyle(color: Colors.red),
              ),
              const SizedBox(height: 10),
              MyButton(onTap: () => Navigator.pop(context), label: 'Close'),
            ],
          ],
        ),
      ),
    );
  }
}