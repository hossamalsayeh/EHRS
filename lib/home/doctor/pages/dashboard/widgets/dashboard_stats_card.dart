
import 'package:flutter/material.dart';
import 'package:ehr_app/utils/locale_helper.dart';
import 'package:ehr_app/core/design_system/responsive_helper.dart';

class DashboardStatsCard extends StatelessWidget {
  final int total;      
  final int completed;  
  final int waiting;    
  final Responsive responsive;

  const DashboardStatsCard({
    super.key,
    required this.total,
    required this.completed,
    required this.waiting,
    required this.responsive,
  });

  @override
  Widget build(BuildContext context) {
    final r = responsive;

    double activeTotal = (completed + waiting).toDouble();
double percent = activeTotal == 0 ? 0 : completed / activeTotal;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      margin: EdgeInsets.symmetric(horizontal: r.w(16), vertical: r.h(8)),
      padding: EdgeInsets.all(r.w(16)),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(r.w(16)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: r.w(10),
            offset: Offset(0, r.h(5)),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TweenAnimationBuilder<int>(
            tween: IntTween(begin: 0, end: total),
            duration: const Duration(milliseconds: 600),
            builder: (context, value, _) {
              return Text(
                "${LocaleHelper.tr("todaysPatients")}: $value",
                style: TextStyle(
                  fontSize: r.sp(14),
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
          SizedBox(height: r.h(12)),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: percent),
            duration: const Duration(milliseconds: 600),
            builder: (context, value, _) {
              return ClipRRect(
                borderRadius: BorderRadius.circular(r.w(10)),
                child: LinearProgressIndicator(
                  value: value,
                  minHeight: r.h(8),
                  backgroundColor: Colors.orange.shade200,
                  valueColor: const AlwaysStoppedAnimation(Colors.green),
                ),
              );
            },
          ),
          SizedBox(height: r.h(10)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${LocaleHelper.tr("completedLabel")}: $completed",
                style: TextStyle(
                  color: Colors.green,
                  fontSize: r.sp(13),
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                "${LocaleHelper.tr("waitingLabel")}: $waiting",
                style: TextStyle(
                  color: Colors.orange,
                  fontSize: r.sp(13),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}















