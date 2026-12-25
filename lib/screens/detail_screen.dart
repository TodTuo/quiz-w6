import 'package:flutter/material.dart';

import '../models/book.dart';

/// Detail: shows one book.
/// TODO(P5) receive the Book in the constructor · button "อ่านจบแล้ว" reports back to Home
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.book});

  final Book book;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('รายละเอียด')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(book.title, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            Text('จำนวนหน้า: ${book.pages}'),
            const SizedBox(height: 8),
            Text(book.finished ? 'สถานะ: อ่านจบแล้ว' : 'สถานะ: กำลังอ่าน'),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => Navigator.of(context).pop(true),
                icon: const Icon(Icons.check),
                label: const Text('อ่านจบแล้ว'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
