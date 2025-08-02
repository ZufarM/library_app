import 'package:flutter/material.dart';
import 'package:library_app/screens/player_screen.dart';
import '../models/book_model.dart';

class BookDetailScreen extends StatelessWidget {
  final Book book;

  const BookDetailScreen({required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Book Details", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: ListView(
          children: [
            const SizedBox(height: 16),

            // Book Cover
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(book.image, height: 380, fit: BoxFit.cover),
            ),

            const SizedBox(height: 24),

            // Title and Author
            Text(book.title, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(book.author, style: TextStyle(fontSize: 16, color: Colors.grey[600])),

            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.headphones, size: 15, color: Colors.blueAccent),
                const SizedBox(width: 4),
                Text("${book.duration} mins", style: TextStyle(color: Colors.grey[500])),
                // Text('$book.duration mins', style: TextStyle(fontSize: 11, color: Colors.grey[500])),
              ],
            ),

            const SizedBox(height: 24),

            // Play Button
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                backgroundColor: Colors.greenAccent,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PlayerScreen(book: book),
                  ),
                );
              },
              icon: Icon(Icons.play_arrow, color: Colors.black),
              label: Text("Play Now", style: TextStyle(color: Colors.black)),
            ),

            const SizedBox(height: 24),

            // Description (placeholder)
            Text(
              "This is a placeholder description. In a real app, you'd show a summary or key points of the book. You can also include the genre, narrator, release date, etc.",
              style: TextStyle(fontSize: 14, height: 1.6, color: Colors.grey[800]),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
