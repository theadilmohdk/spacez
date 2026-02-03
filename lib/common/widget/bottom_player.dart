import 'package:flutter/material.dart';
import 'package:peace_radio/common/const/app_assets.dart';
import 'package:peace_radio/core/extension/context.dart';
import 'package:peace_radio/core/theme/app_colors.dart';

class BottomPlayer extends StatelessWidget {
  const BottomPlayer({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: GestureDetector(
        onTap: () {
          showModalBottomSheet(
            context: context,
            backgroundColor: Colors.white,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(),
            builder: (context) {
              return const _BottomAudioPlayer();
            },
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          color: AppColors.accent,
          child: Row(
            children: [
              Text(
                'Tile of Current Audio',
                style: context.textTheme.titleMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.adaptive.share, color: Colors.white),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.close, color: Colors.white),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.pause, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomAudioPlayer extends StatelessWidget {
  const _BottomAudioPlayer();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: DraggableScrollableSheet(
        expand: false,
        maxChildSize: 0.95,
        initialChildSize: 0.95,
        builder: (context, scrollController) {
          return Column(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                color: AppColors.accent,
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Audio Player title',
                        style: context.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.adaptive.share, color: Colors.white),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close, color: Colors.white),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12.0,
                  vertical: 20,
                ),
                child: Column(
                  children: [
                    Text(
                      'Audio Player title',
                      style: context.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Audio Player description',
                      style: TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),

              Expanded(child: Image.asset(AppAssets.logo)),

              Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [Text('00:00'), Text('00:50')],
                    ),
                  ),
                  Slider(value: 20, max: 100, min: 0, onChanged: (value) {}),
                  const SizedBox(height: 12),
                  Container(
                    color: AppColors.primary,
                    child: Row(
                      spacing: 5,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.replay_10,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.skip_previous,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.play_circle_outline,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.skip_next,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.forward_10,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
