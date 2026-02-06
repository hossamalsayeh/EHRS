
import 'package:ehr_app/core/models/vital_sign_model.dart';
import 'package:flutter/material.dart';

class VitalSignCard extends StatelessWidget {
  final VitalSignModel vital;

  const VitalSignCard({super.key, required this.vital});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(right: 12 ,left: 12,top: 12,bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                vital.icon,
                size: 18,
                color: vital.color,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  vital.title,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          RichText(
            text: TextSpan(
              text: vital.value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
              children: [
                if (vital.unit.isNotEmpty)
                  TextSpan(
                    text: " ${vital.unit}",
                    style: const TextStyle(
                      fontSize: 11,
                      color: Colors.blue,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
















