//
// import 'package:flutter/material.dart';
//
// class HorizontalVideoStrip extends StatelessWidget {
//   final List<String> thumbnails;
//   const HorizontalVideoStrip({super.key, required this.thumbnails});
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       height: 140,
//       child: ListView.builder(
//         scrollDirection: Axis.vertical,
//         itemCount: thumbnails.length,
//         itemBuilder: (_, i) => Padding(
//           padding: const EdgeInsets.all(8),
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(16),
//             child: Image.network(
//               thumbnails[i],
//               width: 200,
//               fit: BoxFit.cover,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
