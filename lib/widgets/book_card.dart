import 'package:flutter/material.dart';

class BookCard extends StatelessWidget {
  final String title;
  final String author;
  final int duration;
  final String imagePath;
  final VoidCallback? onTap;

  const BookCard({
    required this.title,
    required this.author,
    required this.duration,
    required this.imagePath,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140,
        margin: const EdgeInsets.only(right: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: AspectRatio(
                aspectRatio: 3 / 4,
                child: Image.asset(imagePath, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 6),
            Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.bold)),
            Text(author, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            Row(
              children: [
                Icon(Icons.headphones, size: 13, color: Colors.blueAccent),
                const SizedBox(width: 4),
                Text('$duration mins', style: TextStyle(fontSize: 11, color: Colors.grey[500])),
              ],
            ),
          ],
        ),
      )
    );

  }
}
