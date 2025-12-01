import 'package:flutter/material.dart';

class TonerLevelBar extends StatelessWidget {
  final int? percent; // 0 a 100
  final Color color;

  const TonerLevelBar({super.key, this.percent, required this.color});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: percent == null ? false : true,
      child: Row(
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: percent?.toDouble() ?? 0,
                minHeight: 10,
                backgroundColor: Colors.grey.shade300,
                valueColor: AlwaysStoppedAnimation(color),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${(percent ?? 0).toInt()}%',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
