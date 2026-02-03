import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/features/playlist/model/playlist_model.dart';
import 'package:peace_radio/feature/course/features/playlist/view/class_playlist_screen.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';

class PlaylistTabViewCard extends StatelessWidget {
  final PlaylistModel playlist;

  const PlaylistTabViewCard({
    super.key,
    required this.playlist
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.toNamed(ClassPlaylistScreen.route, arguments: {"module_id" : playlist.id});
      },
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  borderRadius: Default.borderRadius5,
                  image: DecorationImage(
                    image: CachedNetworkImageProvider(playlist.imageUrl ?? ''),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      playlist.courseName ?? 'No Title',
                      // overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500
                      ),
                    ),
                    Text(
                      playlist.scholar ?? 'No Description',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 14,
                        fontStyle: FontStyle.italic
                      ),
                    ),
                    Text(
                      '${playlist.totalModules} Classes',
                      style: const TextStyle(
                        color: AppColors.secondaryGrey,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              // Consumer(
              //   builder: (context, ref, child) {
              //     return IconButton(
              //       onPressed: (){
              //         ref.read(currentAudioNotifierProvider.notifier).playAudio(
              //           CurrentPlayModel(title: playlist.courseName??'NA', author: playlist.scholar??'NA', thumbnail: playlist.imageUrl??'NA', description: playlist.courseDescription??'NA')
              //         );
              //         // ref.read(audioPlayerProvider.notifier).playAudio('${playlist.}');
              //       },
              //       icon: const Icon(Icons.play_arrow),
              //     );
              //   },
              // )
            ],
          ),
        ),
      ),
    );
  }
}
