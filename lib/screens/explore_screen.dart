import 'package:flutter/material.dart';
import 'package:library_app/models/book_model.dart';
import 'package:library_app/screens/book_detail_screen.dart';
import '../widgets/book_card.dart';
import '../widgets/category_chip.dart';
import '../data/sample_data.dart';

class ExploreScreen extends StatefulWidget {
  @override
  _ExploreScreenState createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final List<Book> exploreBooks = [...trendingBooks, ...latestBooks, ...popularBooks];
  List<Book> filteredBooks = [];
  TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    filteredBooks = List.from(exploreBooks);
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    setState(() {
      _searchQuery = _searchController.text.trim().toLowerCase();
      if (_searchQuery.isEmpty) {
        filteredBooks = List.from(exploreBooks);
      } else {
        filteredBooks = exploreBooks.where((book) {
          return book.title.toLowerCase().contains(_searchQuery) ||
              book.author.toLowerCase().contains(_searchQuery);
        }).toList();
      }
    });
  }

  void _onSearchButtonPressed() {
    FocusScope.of(context).unfocus();
    _onSearchChanged();
  }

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
                    GestureDetector(
                      onTap: _onSearchButtonPressed,
                      child: Icon(Icons.search, color: Colors.grey[700]),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        decoration: InputDecoration(
                          hintText: "Search",
                          hintStyle: TextStyle(color: Colors.grey[600]),
                          border: InputBorder.none,
                        ),
                        onSubmitted: (_) => _onSearchButtonPressed(),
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
              const SizedBox(height: 24),
              GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                childAspectRatio: 3 / 6,
                crossAxisSpacing: 12,
                children: filteredBooks.map((book) {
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
