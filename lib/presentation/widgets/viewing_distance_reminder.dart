import 'package:flutter/material.dart';

class ViewingDistanceReminder extends StatelessWidget {
  const ViewingDistanceReminder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      color: Colors.yellow.withOpacity(0.1),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.visibility, size: 16, color: Colors.orange),
          SizedBox(width: 8),
          Text(
            'Khoảng cách tối ưu: 45-60cm',
            style: TextStyle(fontSize: 12, color: Colors.orange),
          ),
        ],
      ),
    );
  }
}
