import 'package:flutter/material.dart';

class BadgeProgressWidget extends StatelessWidget {
  final String badgeTitle;
  final int currentPoints;
  final int nextLevelPoints;
  final String date;

  const BadgeProgressWidget({
    Key? key,
    required this.badgeTitle,
    required this.currentPoints,
    required this.nextLevelPoints,
    required this.date,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 5,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Badge and Title Row
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.brown[600],
                    borderRadius: BorderRadius.circular(50),
                  ),
                  padding: EdgeInsets.all(8),
                  child: Icon(
                    Icons.star, 
                    color: Colors.white, 
                    size: 24,
                  ),
                ),
                SizedBox(width: 10),
                Text(
                  badgeTitle,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),

            // Progress Circle
            Row(
              children: [
                CircularProgressIndicator(
                  value: currentPoints / nextLevelPoints,
                  strokeWidth: 5,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.yellow),
                ),
                SizedBox(width: 15),
                Text(
                  '$currentPoints pontos',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),

            // Next Level Points and Date
            Text(
              '$nextLevelPoints pontos para o próximo patamar',
              style: TextStyle(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
            SizedBox(height: 5),
            Text(
              'Data da conquista: $date',
              style: TextStyle(
                fontSize: 12,
                color: Colors.black45,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


