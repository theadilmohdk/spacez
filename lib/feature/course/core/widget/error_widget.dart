// import 'package:flutter/material.dart';
// import 'package:peace_radio/feature/course/utils/constant/assets.dart';

// class MyErrorWidget extends StatelessWidget {
//   final String error;
//   final double height;

//   const MyErrorWidget({super.key, required this.error, required this.height});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Image(
//             image: const AssetImage(AppAssets.errorImage),
//             height: height,
//             width: height,
//           ),
//           const SizedBox(height: 15),
//           Text(
//             error,
//             textAlign: TextAlign.center,
//             style: const TextStyle(fontSize: 15, color: Colors.red),
//             maxLines: 2,
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:peace_radio/feature/course/utils/constant/assets.dart';

class MyErrorWidget extends StatelessWidget {
  final String error;
  final double height;
  final VoidCallback? onRetry;

  const MyErrorWidget({
    super.key,
    required this.error,
    required this.height,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image(
            image: const AssetImage(AppAssets.errorImage),
            height: height,
            width: height,
          ),
          const SizedBox(height: 15),
          Text(
            error,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 15, color: Colors.red),
            maxLines: 2,
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 15),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh, size: 18),
              label: const Text('Retry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}