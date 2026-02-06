
import 'package:flutter/material.dart';

class SectionContainer extends StatelessWidget {
  final String title;
  final String? buttonText;
  final VoidCallback? onAddPressed;
  final List<Widget> children;

  const SectionContainer({
    super.key,
    required this.title,
    required this.children,
    this.buttonText,
    this.onAddPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(title,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Color.fromARGB(255, 11, 45, 196))),
              ),
              if (buttonText != null && onAddPressed != null)
                InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: onAddPressed,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.blue.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(buttonText!,
                        style: const TextStyle(
                            color: Colors.blue, fontWeight: FontWeight.w600, fontSize: 13)),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}















// import 'package:flutter/material.dart';

// class SectionContainer extends StatelessWidget {
//   final String title;
//   final String? buttonText;
//   final VoidCallback? onAddPressed;
//   final List<Widget> children;

//   const SectionContainer({
//     super.key,
//     required this.title,
//     required this.children,
//     this.buttonText,
//     this.onAddPressed,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 16),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: const [
//           BoxShadow(color: Colors.black12, blurRadius: 6),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// Title + Add button (اختياري)
//           Row(
//             children: [
//               Expanded(
//                 child: Text(
//                   title,
//                   style: const TextStyle(
//                     fontWeight: FontWeight.bold,
//                     fontSize: 16,
//                     color: Color.fromARGB(255, 11, 45, 196),
//                   ),
//                 ),
//               ),

//               if (buttonText != null && onAddPressed != null)
//                 InkWell(
//                   borderRadius: BorderRadius.circular(10),
//                   onTap: onAddPressed,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 14,
//                       vertical: 8,
//                     ),
//                     decoration: BoxDecoration(
//                       color: Colors.blue.withOpacity(0.12),
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                     child: Text(
//                       buttonText!,
//                       style: const TextStyle(
//                         color: Colors.blue,
//                         fontWeight: FontWeight.w600,
//                         fontSize: 13,
//                       ),
//                     ),
//                   ),
//                 ),
//             ],
//           ),

//           const SizedBox(height: 12),
//           ...children,
//         ],
//       ),
//     );
//   }
// }








