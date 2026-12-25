import 'package:flutter/material.dart';

import '../models/book.dart';
import '../validators.dart';

/// Add: a Form with two fields (title, pages) that use lib/validators.dart.
/// TODO(P2) show the error under each field; Save only when the form is valid
/// TODO(P4) Save pops a Book back to Home
/// TODO(P6) release what you create in this State
class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _pagesController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _pagesController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final book = Book(_titleController.text.trim(), int.parse(_pagesController.text.trim()));
    Navigator.of(context).pop(book);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มหนังสือ')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text('เพิ่มหนังสือ', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(limitsText()),
            const SizedBox(height: 20),
            TextFormField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: 'ชื่อหนังสือ', border: OutlineInputBorder()),
              validator: validateTitle,
              textInputAction: TextInputAction.next,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _pagesController,
              decoration: const InputDecoration(labelText: 'จำนวนหน้า', border: OutlineInputBorder()),
              keyboardType: TextInputType.number,
              validator: validatePages,
              onFieldSubmitted: (_) => _save(),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save),
              label: const Text('บันทึก'),
            ),
          ],
        ),
      ),
    );
  }
}
