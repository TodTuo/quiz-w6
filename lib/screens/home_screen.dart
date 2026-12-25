import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart';
import 'add_screen.dart';
import 'detail_screen.dart';

/// Home: shows the reading log.
/// TODO(P1) AppBar title contains studentId · empty-state text when the list is empty
/// TODO(P3) each row is a Row (not ListTile): CircleAvatar(pages) · title · status icon
///          counter "อ่านจบ m/n เล่ม" · a very long title must not overflow
/// TODO(P4) FAB opens AddScreen and waits for the Book it pops
/// TODO(P5) tapping a row opens DetailScreen(book: ...) and waits for true
/// TODO(P6) decide where the list lives
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Book> _books = <Book>[];

  Future<void> _addBook() async {
    final book = await Navigator.of(context).push<Book>(
      MaterialPageRoute<Book>(builder: (_) => const AddScreen()),
    );
    if (!mounted) return;
    if (book != null) setState(() => _books.add(book));
  }

  Future<void> _openDetail(Book book) async {
    final finished = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(builder: (_) => DetailScreen(book: book)),
    );
    if (!mounted) return;
    if (finished == true) setState(() => book.finished = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('บันทึกการอ่าน · $studentId')),
      body: _books.isEmpty
          ? const Center(child: Text('ยังไม่มีหนังสือ กด + เพื่อเพิ่ม'))
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'อ่านจบ ${_books.where((book) => book.finished).length}/${_books.length} เล่ม',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    itemCount: _books.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final book = _books[index];
                      return InkWell(
                        onTap: () => _openDetail(book),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Row(
                            children: [
                              CircleAvatar(child: Text('${book.pages}')),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  book.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    decoration: book.finished
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                book.finished ? Icons.check_circle : Icons.menu_book,
                                color: book.finished ? Colors.green : null,
                                semanticLabel: book.finished ? 'อ่านจบแล้ว' : 'กำลังอ่าน',
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addBook,
        child: const Icon(Icons.add),
      ),
    );
  }
}
