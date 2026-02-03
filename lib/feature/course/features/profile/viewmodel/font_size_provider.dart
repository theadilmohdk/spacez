// lib/core/provider/font_size_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/config/local_database/local_pref.dart';

enum FontSizeOption {
  small(0.9, 'Small'),
  medium(1.0, 'Medium'),
  large(1.1, 'Large'),
  extraLarge(1.2, 'Extra Large');

  final double scale;
  final String label;
  const FontSizeOption(this.scale, this.label);
}

class FontSizeNotifier extends StateNotifier<FontSizeOption> {
  FontSizeNotifier() : super(FontSizeOption.medium) {
    _loadFontSize();
  }

  static const String _fontSizeKey = 'app_font_size';

  Future<void> _loadFontSize() async {
    final savedScale = await LocalPref.getString(_fontSizeKey);
    if (savedScale != null) {
      state = FontSizeOption.values.firstWhere(
        (option) => option.name == savedScale,
        orElse: () => FontSizeOption.medium,
      );
    }
  }

  Future<void> setFontSize(FontSizeOption option) async {
    state = option;
    await LocalPref.setString(_fontSizeKey, option.name);
  }
}

final fontSizeProvider = StateNotifierProvider<FontSizeNotifier, FontSizeOption>(
  (ref) => FontSizeNotifier(),
);