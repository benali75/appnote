import 'package:flutter/material.dart';
import 'note.dart';
import 'db_helper.dart';

class EditNoteScreen extends StatefulWidget {
  final Note? note;
  const EditNoteScreen({super.key, this.note});

  @override
  State<EditNoteScreen> createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends State<EditNoteScreen> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _contentController = TextEditingController();
  bool _isImportant = false;
  String? _message;

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      _titleController.text = widget.note!.title;
      _contentController.text = widget.note!.content;
      _isImportant = widget.note!.important;
    }
  }

  Future<void> _saveNote() async {
    String title = _titleController.text.trim();
    String content = _contentController.text.trim();
    if (title.isEmpty) {
      setState(() {
        _message = "Le titre ne peut pas être vide.";
      });
      return;
    }

    Note newNote = Note(
      id: widget.note?.id,
      title: title,
      content: content,
      date: DateTime.now(),
      important: _isImportant,
    );

    if (widget.note == null) {
      // Nouvelle note
      await DBHelper().insertNote(newNote);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Note ajoutée avec succès !')),
      );
    } else {
      // Édition d'une note existante
      await DBHelper().updateNote(newNote);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Note mise à jour avec succès !')),
      );
    }
    Navigator.pop(context, true);
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? 'Nouvelle Note' : 'Éditer la Note'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              _isImportant ? Icons.star : Icons.star_border,
              color: _isImportant ? Colors.amber : Colors.grey,
            ),
            onPressed: () {
              setState(() {
                _isImportant = !_isImportant;
              });
            },
            tooltip: 'Marquer comme important',
          ),
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveNote,
            tooltip: 'Sauvegarder la note',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Titre',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.title),
              ),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            if (_message != null)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  _message!,
                  style: const TextStyle(color: Colors.red, fontSize: 14),
                ),
              ),
            const SizedBox(height: 16),
            Expanded(
              child: TextField(
                controller: _contentController,
                decoration: const InputDecoration(
                  labelText: 'Contenu',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.text_fields),
                ),
                maxLines: null,
                expands: true,
                keyboardType: TextInputType.multiline,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
