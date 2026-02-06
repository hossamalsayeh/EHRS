
import 'package:flutter/material.dart';

class RecentVisitCard extends StatelessWidget {
  final String date;
  final String diagnosis;
  final String? notes;

  const RecentVisitCard({
    super.key,
    required this.date,
    required this.diagnosis,
    this.notes,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Date
          Row(
            children: [
              const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
              const SizedBox(width: 6),
              Text(
                date,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 10),

          /// Diagnosis
          Text(
            diagnosis,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),

          if (notes != null && notes!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                notes!,
                style: const TextStyle(fontSize: 13, color: Colors.grey),
              ),
            ),
        ],
      ),
    );
  }
}











