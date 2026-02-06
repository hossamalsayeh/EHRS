
import 'package:ehr_app/core/models/surgery_model.dart';
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class SurgeryCard extends StatelessWidget {
  final SurgeryModel surgery;
  final VoidCallback? onEdit;

  const SurgeryCard({
    super.key,
    required this.surgery,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.orange.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  surgery.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
              InkWell(
                onTap: onEdit,
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    LocaleHelper.tr('edit'),
                    style: const TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '${surgery.date.day} / ${surgery.date.month} / ${surgery.date.year}',
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
          if (surgery.notes.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              surgery.notes,
              style: const TextStyle(fontSize: 13),
            ),
          ],
        ],
      ),
    );
  }
}
















// import 'package:ehr_app/core/models/surgery_model.dart';
// import 'package:flutter/material.dart';

// class SurgeryCard extends StatelessWidget {
//   final SurgeryModel surgery;

//   const SurgeryCard({super.key, required this.surgery});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade50,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             surgery.name,
//             style: const TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: 15,
//             ),
//           ),
//           const SizedBox(height: 4),
//           Text(
//             '${surgery.date.day} / ${surgery.date.month} / ${surgery.date.year}',
//             style: const TextStyle(
//               color: Colors.grey,
//               fontSize: 12,
//             ),
//           ),
//           if (surgery.notes.isNotEmpty) ...[
//             const SizedBox(height: 8),
//             Text(
//               surgery.notes,
//               style: const TextStyle(fontSize: 13),
//             ),
//           ],
//         ],
//       ),
//     );
//   }
// }





