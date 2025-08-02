import 'package:flutter/material.dart';
import 'package:library_app/screens/book_detail_screen.dart';
import 'package:library_app/widgets/continue_listening_tile.dart';
import '../models/book_model.dart';
import '../data/sample_data.dart';
import '../widgets/book_card.dart';

class MylibraryScreen extends StatelessWidget {
  // Merge data
  final List<Book> savedBooks = [...latestBooks, ...popularBooks];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: ListView(
            children: [
              Text("My Library", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),

              // Continue Listening
              Text("Continue Listening", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              ...savedBooks.take(2).map((book) => ContinueListeningTile(book: book, progress: 0.4,)),

              const SizedBox(height: 24),

              // Saved Books
              Text("Saved Books", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                childAspectRatio: 3 / 5,
                crossAxisSpacing: 12,
                children: savedBooks.map((book) {
                  return BookCard(
                    title: book.title,
                    author: book.author,
                    duration: book.duration,
                    imagePath: book.image,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BookDetailScreen(book: book),
                        ),
                      );
                    },
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}