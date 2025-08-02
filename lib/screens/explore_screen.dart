import 'package:flutter/material.dart';
import 'package:library_app/screens/book_detail_screen.dart';
import '../widgets/book_card.dart';
import '../widgets/category_chip.dart';
import '../data/sample_data.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: ListView(
            children: [
              Text("Explore", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              
              const SizedBox(height: 16),

              // Search bar
              Container(
                margin: const EdgeInsets.only(top: 4),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 20,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(Icons.search, color: Colors.grey[700]),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: "Title, author or topic",
                          hintStyle: TextStyle(color: Colors.grey[600]),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.filter_alt_outlined, size: 20, color: Colors.grey[800]),
                    ),
                  ],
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

              // Trending Books
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Trending", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                  Text("View All", style: TextStyle(color: Colors.blueAccent)),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 270,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: trendingBooks.length,
                  itemBuilder: (context, index) {
                    final book = trendingBooks[index];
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
