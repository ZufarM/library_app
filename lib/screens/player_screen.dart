import 'package:flutter/material.dart';
import '../models/book_model.dart';

class PlayerScreen extends StatelessWidget {
  final Book book;

  const PlayerScreen({required this.book});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF04324A),
      body: SafeArea(
        child: Column(
          children: [
            // Top bar: download, like, more
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(Icons.expand_more, color: Colors.white),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  Row(
                    children: const [
                      Icon(Icons.favorite_border, color: Colors.white),
                      SizedBox(width: 20),
                      Icon(Icons.more_horiz, color: Colors.white),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Book cover
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 32),
                padding: const EdgeInsets.all(8),
                color: Colors.white,
                child: Image.asset(book.image, height: 300),
              ),
            ),

            const SizedBox(height: 24),

            // Title and Author
            Text(
              book.title,
              style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              book.author,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),

            const SizedBox(height: 30),

            // Slider
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                children: [
                  Slider(
                    value: 108, // in seconds
                    max: 1520,  // 25 min 20s
                    activeColor: Colors.greenAccent,
                    inactiveColor: Colors.white30,
                    onChanged: (value) {},
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text("01:48", style: TextStyle(color: Colors.white70, fontSize: 12)),
                      Text("25:20", style: TextStyle(color: Colors.white70, fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Controls
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                Icon(Icons.skip_previous_rounded, color: Colors.white, size: 36),
                Icon(Icons.replay_10, color: Colors.white, size: 30),
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.play_arrow, color: Colors.black, size: 36),
                ),
                Icon(Icons.forward_10, color: Colors.white, size: 30),
                Icon(Icons.skip_next_rounded, color: Colors.white, size: 36),
              ],
            ),

            const Spacer(),

            // Bottom miniplayer / queue
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: const [
                  Icon(Icons.music_note_rounded, color: Colors.white),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "Lovingkindness",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                  Icon(Icons.chevron_right, color: Colors.white),
                ],
              ),
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
