import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/utils/constant/default.dart';


class ExclusiveCardWidget extends StatelessWidget {
  final Map<String,dynamic> course;
  const ExclusiveCardWidget({super.key, required this.course});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 5),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow:  [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 5,
            offset: const Offset(3, 3)
          )
        ]
      ),
      width: MediaQuery.sizeOf(context).width * 0.38,
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: CachedNetworkImageProvider('${course['image_url']}')
                    )
                  ),
                ),
              ),
              const SizedBox(height: 5),
               Text(
                '${course['course_name']}',
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: AppColors.primaryTextColor,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
               Text(
                '${course['scholar']}',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.secondaryAccent,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
          if(course['is_checked'] == 0) Align(
            alignment: Alignment.topRight,
            child:  Container(
              padding: const EdgeInsets.symmetric(horizontal: 5,vertical: 2),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(5),
              ),
              child: const Text(
                'LIVE',
                style: TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                    fontWeight: FontWeight.w600
                ),
              ),
            ),
          ),
          if(course['price'] != 0) Align(
            alignment: Alignment.topRight,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
              decoration: BoxDecoration(
                borderRadius: Default.borderRadius5,
                color: AppColors.primary,
              ),
              child: Text(
                '₹ ${course['price']}/-',
                style: const TextStyle(
                  color: AppColors.onPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          if(course['price'] != 0) Align(
            alignment: const Alignment(1,0.4),
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: const Color(0XFFFAF4E1),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.star, color: Color(0XFFFFC403), size: 14),
                  const SizedBox(width: 3),
                  Text(
                    '${course['average_rating']??5}',
                    style: const TextStyle(
                      color: Color(0XFFFFC403),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
