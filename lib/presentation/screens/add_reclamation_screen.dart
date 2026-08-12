import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:reclation_management/core/theme/app_theme.dart';
import 'package:reclation_management/domain/entities.dart';
import 'package:reclation_management/domain/repositories/repository.dart';

class AddReclamationScreen extends StatefulWidget {
  final Client client;
  final AppRepository repository;

  const AddReclamationScreen({super.key, required this.client, required this.repository});

  @override
  State<AddReclamationScreen> createState() => _AddReclamationScreenState();
}

class _AddReclamationScreenState extends State<AddReclamationScreen> {
  final _subject = TextEditingController();
  final _description = TextEditingController();
  String _priority = 'Moyenne';
  final ImagePicker _picker = ImagePicker();
  XFile? _image;

  @override
  void dispose() {
    _subject.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (picked != null) {
      setState(() => _image = picked);
    }
  }

  void _save() {
    if (_subject.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez remplir le sujet')),
      );
      return;
    }
    final all = widget.repository.getReclamations();
    final id = 'R${(all.length + 1).toString().padLeft(3, '0')}';
    widget.repository.addReclamation(
      Reclamation(
        id: id,
        clientId: widget.client.id,
        subject: _subject.text.trim(),
        description: _description.text.trim(),
        status: 'Nouveau',
        priority: _priority,
        date: DateTime.now().toString().substring(0, 10),
        imagePath: _image?.path,
      ),
    );
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nouvelle réclamation')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _subject,
              decoration: const InputDecoration(
                labelText: 'Sujet',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _description,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Priorité',
                border: OutlineInputBorder(),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _priority,
                  isDense: true,
                  items: const [
                    DropdownMenuItem(value: 'Basse', child: Text('Basse')),
                    DropdownMenuItem(value: 'Moyenne', child: Text('Moyenne')),
                    DropdownMenuItem(value: 'Haute', child: Text('Haute')),
                  ],
                  onChanged: (v) => setState(() => _priority = v ?? 'Moyenne'),
                ),
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.image),
              label: Text(_image == null ? 'Ajouter une image' : 'Changer l’image'),
            ),
            if (_image != null) ...[
              const SizedBox(height: 12),
              Image.file(File(_image!.path), height: 180, fit: BoxFit.cover),
            ],
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(backgroundColor: AppTheme.orangeBrand),
                child: const Text('Enregistrer', style: TextStyle(color: Colors.black87)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
