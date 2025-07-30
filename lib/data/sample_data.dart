import 'package:flutter/material.dart';
import '../models/book_model.dart';
import '../models/category_model.dart';

final List<Category> categories = [
  Category(name: 'Society & Culture', color: Colors.lightBlue),
  Category(name: 'Sex & Relationships', color: Colors.pinkAccent),
  Category(name: 'Education', color: Colors.purple),
  Category(name: 'Career & Success', color: Colors.teal),
  Category(name: 'Economics', color: Colors.orange),
  Category(name: 'Money & Investments', color: Colors.green),
  Category(name: 'Health & Nutrition', color: Colors.lightGreen),
];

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

final List<Book> trendingBooks = [
  Book(
    title: 'Fourteen Talks by Age Fourteen',
    author: 'Michelle Icard',
    duration: 26,
    image: 'assets/talks.png',
  ),
  Book(
    title: 'Work Won’t Love You Back',
    author: 'Sarah Jaffe',
    duration: 30,
    image: 'assets/work.png',
  ),
];

