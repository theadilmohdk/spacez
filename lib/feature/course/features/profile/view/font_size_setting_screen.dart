// lib/features/profile/view/font_size_settings_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/app_app_bar.dart';
import 'package:peace_radio/feature/course/features/profile/viewmodel/font_size_provider.dart';

class FontSizeSettingsScreen extends ConsumerWidget {
  const FontSizeSettingsScreen({super.key});

  static const String route = '/font-size-settings';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentFontSize = ref.watch(fontSizeProvider);

    return Scaffold(
      body: Column(
        children: [
          const AppAppBar(title: 'Font Size',showBack: true,),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Preview Text',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'This is how your text will appear in the app with the selected font size.',
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Select Font Size:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                ...FontSizeOption.values.map((option) {
                  return RadioListTile<FontSizeOption>(
                    title: Text(option.label),
                    subtitle: Text('${(option.scale * 100).toInt()}%'),
                    value: option,
                    groupValue: currentFontSize,
                    activeColor: AppColors.primary,
                    onChanged: (value) {
                      if (value != null) {
                        ref.read(fontSizeProvider.notifier).setFontSize(value);
                      }
                    },
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}