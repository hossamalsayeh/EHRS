
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';

class ChronicDiseasesSection extends StatelessWidget {
  final String? disease; 
  final Function(String) onEdit;

  const ChronicDiseasesSection({
    super.key,
    required this.disease,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocaleHelper.tr('chronic_diseases'),
          style: TextStyle(fontSize: r.sp(16), fontWeight: FontWeight.bold , color: Theme.of(context).primaryColor),
        ),
        SizedBox(height: r.h(8)),

        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(r.w(16)),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 6,
                offset: Offset(0, 3),
              ),
            ],
          ),
          padding: EdgeInsets.symmetric(horizontal: r.w(12), vertical: r.h(12)),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  disease ?? LocaleHelper.tr('no_chronic_disease'),
                  style: TextStyle(
                    fontSize: r.sp(14),
                    fontWeight: FontWeight.w600,
                    color: disease != null ? Colors.black87 : Colors.grey,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => _openEditDialog(context, disease ?? '', onEdit),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: r.w(12), vertical: r.h(6)),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(r.w(12)),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.edit, size: r.sp(16), color: Colors.blue),
                      SizedBox(width: r.w(4)),
                      Text(
                        LocaleHelper.tr('edit'),
                        style: TextStyle(
                          fontSize: r.sp(14),
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _openEditDialog(BuildContext context, String current, Function(String) onEdit) async {
    final r = Responsive(context);
    final controller = TextEditingController(text: current);

    await Future.delayed(const Duration(milliseconds: 150));

    showDialog(
      context: context,
      builder: (_) {
        final isRTL = Directionality.of(context) == TextDirection.rtl;
        return Directionality(
          textDirection: isRTL ? TextDirection.rtl : TextDirection.ltr,
          child: AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(r.w(24))),
            title: Text(LocaleHelper.tr('edit_chronic_disease')),
            content: TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: LocaleHelper.tr('enter_chronic_disease'),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(r.w(18))),
              ),
            ),
            actions: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(r.w(12))),
                ),
                onPressed: () {
                  final text = controller.text.trim();
                  if (text.isNotEmpty) onEdit(text);
                  Navigator.pop(context);
                },
                child: Text(LocaleHelper.tr('save')),
              ),
            ],
          ),
        );
      },
    );
  }
}









