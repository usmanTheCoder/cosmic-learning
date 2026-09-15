// import 'package:flutter/material.dart';
//
//
// import 'gemini_history_detail.dart';
//
// class GeminiHistoryPage extends StatelessWidget {
//   const GeminiHistoryPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final user = FirebaseAuth.instance.currentUser;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("History"),
//       ),
//       body: user == null
//           ? const Center(child: Text("Please login"))
//           : StreamBuilder<QuerySnapshot>(
//         stream: FirebaseFirestore.instance
//             .collection('geminiHistory')
//             .where('userId', isEqualTo: user.uid)
//             .snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//             return const Center(child: Text("No history found"));
//           }
//
//           final docs = snapshot.data!.docs;
//
//           docs.sort((a, b) {
//             final t1 = (a['createdAt'] as Timestamp?)?.toDate() ??
//                 DateTime(1970);
//             final t2 = (b['createdAt'] as Timestamp?)?.toDate() ??
//                 DateTime(1970);
//             return t2.compareTo(t1);
//           });
//
//           return ListView.builder(
//             itemCount: docs.length,
//             itemBuilder: (context, index) {
//               final data = docs[index].data() as Map<String, dynamic>;
//
//               final heading = data['heading'] ?? 'No heading';
//               final response = data['response'] ?? 'No response';
//               final prompt = data['prompt'] ?? heading;
//               final Timestamp? createdAtTs = data['createdAt'];
//               final createdAt = createdAtTs != null
//                   ? createdAtTs.toDate()
//                   : DateTime.now();
//
//               return ListTile(
//                 leading: const Icon(Icons.chat),
//                 title: Text(
//                   heading,
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//                 subtitle: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       response,
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     Text(
//                       "${createdAt.toLocal()}",
//                       style: const TextStyle(
//                           fontSize: 12, color: Colors.grey),
//                     ),
//                   ],
//                 ),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => GeminiHistoryDetailPage(
//                         heading: heading,
//                         prompt: prompt,
//                         response: response,
//                       ),
//                     ),
//                   );
//                 },
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
