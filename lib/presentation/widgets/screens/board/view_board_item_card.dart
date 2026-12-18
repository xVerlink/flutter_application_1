import 'package:flutter/material.dart';

class ViewBoardItemCard extends StatelessWidget {
  final String title;
  final String description;
  final String deadline;
  final VoidCallback? onTap;

  const ViewBoardItemCard({
    required this.title,
    required this.description,
    required this.deadline,
    this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        title: Text(title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(description),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.event, size: 16),
                const SizedBox(width: 4),
                Text(deadline),
              ],
            ),
          ],
        ),
      ),
    );
  }
}