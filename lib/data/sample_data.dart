import '../models/book_model.dart';
import '../models/category_model.dart';

final List<Book> popularBooks = [
  Book(
    title: 'Journey of Awakening',
    author: 'Ram Dass',
    duration: 23,
    image: 'assets/journey.png',
  ),
  Book(
    title: '#Upcycle Your Job',
    author: 'Anna Meller',
    duration: 21,
    image: 'assets/upcycle.png',
  ),
  Book(
    title: 'Winners',
    author: 'Jide Zito',
    duration: 24,
    image: 'assets/winners.png',
  ),
];

final List<Book> latestBooks = [
  Book(
    title: 'Loving Kindness',
    author: 'Sharon Salzberg',
    duration: 18,
    image: 'assets/lovingkindness.png',
  ),
  Book(
    title: 'Born to Win',
    author: 'Zig Ziglar',
    duration: 25,
    image: 'assets/borntowin.png',
  ),
  Book(
    title: 'The Power Within',
    author: 'Eliza Gray',
    duration: 22,
    image: 'assets/powerwithin.png',
  ),
];

final List<Category> categories = [
  Category(name: 'Society & Culture'),
  Category(name: 'Sex & Relationships'),
  Category(name: 'Education'),
];