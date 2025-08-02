import 'package:flutter/material.dart';
import 'package:library_app/screens/book_detail_screen.dart';
import '../widgets/book_card.dart';
import '../widgets/category_chip.dart';
import '../data/sample_data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: ListView(
            children: [
              Text("For You", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              
              const SizedBox(height: 16),

              // Most Popular
              Text("Most Popular", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 4),
              Text("We think you'll like, based on your past preferences",
                  style: TextStyle(fontSize: 14, color: Colors.grey[600])),
              const SizedBox(height: 12),

              SizedBox(
                height: 270,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: popularBooks.length,
                  itemBuilder: (context, index) {
                    final book = popularBooks[index];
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
                  },
                ),
              ),

              const SizedBox(height: 24),

              // Categories
              Text("Categories", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: categories.map((cat) => Padding(
                    padding: const EdgeInsets.only(right: 4.0),
                      child: CategoryChip(
                        label: cat.name,
                        color: cat.color,
                      ),
                    ))
                  .toList(),
                ),
              ),

              const SizedBox(height: 24),

              // Latest
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Latest", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  Text("View All", style: TextStyle(color: Colors.blueAccent)),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 270,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: latestBooks.length,
                  itemBuilder: (context, index) {
                    final book = latestBooks[index];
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
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}