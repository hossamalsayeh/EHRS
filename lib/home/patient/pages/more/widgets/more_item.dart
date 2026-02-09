import 'package:flutter/material.dart';

/// Pressable MoreItem مع انيميشن عند الضغط
class MoreItem extends StatefulWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? color;

  const MoreItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.color,
  });

  @override
  State<MoreItem> createState() => _MoreItemState();
}

class _MoreItemState extends State<MoreItem> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) async {
        await Future.delayed(const Duration(milliseconds: 120)); // وقت قصير زي التطبيقات الكبيرة
        if (mounted) setState(() => _pressed = false);
        widget.onTap(); // هنا بنفتح الصفحة بعد الانيميشن
      },
      onTapCancel: () {
        setState(() => _pressed = false);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        transform: _pressed
            ? (Matrix4.identity()..scale(0.97))
            : Matrix4.identity(),
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: ListTile(
          leading: Icon(widget.icon, color: widget.color ?? Colors.blue),
          title: Text(
            widget.title,
            style: TextStyle(
              color: widget.color ?? Colors.black,
              fontWeight: FontWeight.w500,
            ),
          ),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: null, // مهم: نسيبها null عشان ما تعطلش الانيميشن
        ),
      ),
    );
  }
}







// import 'package:flutter/material.dart';

// class MoreItem extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final VoidCallback onTap;
//   final Color? color;

//   const MoreItem({
//     super.key,
//     required this.icon,
//     required this.title,
//     required this.onTap,
//     this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//       ),
//       child: ListTile(
//         leading: Icon(icon, color: color ?? Colors.blue),
//         title: Text(
//           title,
//           style: TextStyle(
//             color: color ?? Colors.black,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//         trailing: const Icon(Icons.arrow_forward_ios, size: 16),
//         onTap: onTap,
//       ),
//     );
//   }
// }
