
import 'package:flutter/material.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';
import 'package:ehr_app/utils/locale_helper.dart';
 
class MultiSelectMedicalSection extends StatelessWidget {
  final String title;
  final String emptyText;
  final String editText;
  final String? value;
  final List<String> items;
  final Function(String) onSave;
 
  const MultiSelectMedicalSection({
    super.key,
    required this.title,
    required this.emptyText,
    required this.editText,
    required this.items,
    required this.onSave,
    this.value,
  });
 
  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    final primaryColor = Theme.of(context).primaryColor;
    final isArabic = LocaleHelper.isRTL();
 
    final Set<String> selected = value == null || value!.isEmpty
        ? {}
        : value!.split('\n').toSet();
 
    String search = '';
 
    return StatefulBuilder(
      builder: (ctx, setStateSheet) {
        final filtered = items
            .where((e) => e.toLowerCase().contains(search.toLowerCase()))
            .toList();
 
        return Directionality(
          textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
          child: Container(
            height: r.screenHeight * 0.72,
            padding: EdgeInsets.all(r.w(20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Handle
                Center(
                  child: Container(
                    width: r.w(40),
                    height: r.h(4),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(r.w(4)),
                    ),
                  ),
                ),
                SizedBox(height: r.h(16)),
 
                Text(
                  editText,
                  style: TextStyle(
                    fontSize: r.sp(18),
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
                SizedBox(height: r.h(16)),
 
                TextField(
                  decoration: InputDecoration(
                    hintText: LocaleHelper.tr('search'),
                    prefixIcon: Icon(Icons.search,
                        color: primaryColor.withOpacity(0.6)),
                    hintStyle: TextStyle(
                        fontSize: r.sp(13), color: Colors.grey.shade400),
                    filled: true,
                    fillColor: primaryColor.withOpacity(0.04),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(r.w(14)),
                      borderSide:
                          BorderSide(color: primaryColor.withOpacity(0.15)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(r.w(14)),
                      borderSide:
                          BorderSide(color: primaryColor.withOpacity(0.15)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(r.w(14)),
                      borderSide: BorderSide(color: primaryColor),
                    ),
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: r.w(14), vertical: r.h(12)),
                  ),
                  onChanged: (v) => setStateSheet(() => search = v),
                ),
                SizedBox(height: r.h(14)),
 
                /// List
                Expanded(
                  child: filtered.isEmpty
                      ? Center(
                          child: Text(
                            LocaleHelper.tr('noResultsFound'),
                            style: TextStyle(
                                fontSize: r.sp(13),
                                color: Colors.grey.shade400),
                          ),
                        )
                      : ListView.builder(
                          itemCount: filtered.length,
                          itemBuilder: (ctx, i) {
                            final item = filtered[i];
                            final isSelected = selected.contains(item);
 
                            return GestureDetector(
                              onTap: () {
                                setStateSheet(() {
                                  if (isSelected) {
                                    selected.remove(item);
                                  } else {
                                    selected.add(item);
                                  }
                                });
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 180),
                                margin: EdgeInsets.only(bottom: r.h(6)),
                                padding: EdgeInsets.symmetric(
                                    horizontal: r.w(12), vertical: r.h(10)),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? primaryColor.withOpacity(0.08)
                                      : const Color(0xFFF7F9FC),
                                  borderRadius:
                                      BorderRadius.circular(r.w(12)),
                                  border: Border.all(
                                    color: isSelected
                                        ? primaryColor.withOpacity(0.4)
                                        : Colors.transparent,
                                    width: 1.2,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 180),
                                      width: r.w(20),
                                      height: r.w(20),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? primaryColor
                                            : Colors.white,
                                        border: Border.all(
                                          color: isSelected
                                              ? primaryColor
                                              : Colors.grey.shade300,
                                        ),
                                        borderRadius:
                                            BorderRadius.circular(r.w(6)),
                                      ),
                                      child: isSelected
                                          ? Icon(Icons.check,
                                              size: r.sp(13),
                                              color: Colors.white)
                                          : null,
                                    ),
                                    SizedBox(width: r.w(12)),
                                    Expanded(
                                      child: Text(
                                        item,
                                        style: TextStyle(
                                          fontSize: r.sp(13),
                                          color: isSelected
                                              ? primaryColor
                                              : const Color(0xFF333333),
                                          fontWeight: isSelected
                                              ? FontWeight.w600
                                              : FontWeight.normal,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                ),
                SizedBox(height: r.h(16)),
 
                /// Save Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: r.h(14)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(r.w(14)),
                      ),
                      elevation: 0,
                    ),
                    icon: Icon(Icons.save_outlined, size: r.sp(18)),
                    label: Text(
                      LocaleHelper.tr('save'),
                      style: TextStyle(
                          fontSize: r.sp(14), fontWeight: FontWeight.w700),
                    ),
                    onPressed: () {
                      final result = selected.join('\n');
                      onSave(result);
                      Navigator.pop(ctx);
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}


