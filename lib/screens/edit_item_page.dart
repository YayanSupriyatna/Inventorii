import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../data/inventory_store.dart';
import '../models/inventory_item.dart';

class EditItemPage extends StatefulWidget {
  final InventoryItem item;
  const EditItemPage({super.key, required this.item});

  @override
  State<EditItemPage> createState() => _EditItemPageState();
}

class _EditItemPageState extends State<EditItemPage> {
  final _form = GlobalKey<FormState>();
  late TextEditingController _name;
  late TextEditingController _stock;
  late String _category;
  String? _photoPath;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.item.name);
    _stock = TextEditingController(text: widget.item.stock.toString());
    _category = widget.item.category;
    _photoPath = widget.item.photoPath;
  }

  Future<void> _pickImage() async {
    final XFile? f = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );
    if (f != null) setState(() => _photoPath = f.path);
  }

  void _save() {
    if (!_form.currentState!.validate()) return;
    final updated = widget.item.copyWith(
      name: _name.text,
      category: _category,
      stock: int.tryParse(_stock.text) ?? 0,
      photoPath: _photoPath,
    );
    InventoryStore.instance.update(updated);
    Navigator.pop(context, true);
  }

  void _delete() {
    InventoryStore.instance.deleteById(widget.item.id);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar dengan logo (bukan teks)
      appBar: AppBar(
        automaticallyImplyLeading: true,
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
        centerTitle: true,
        title: Image.asset(
          "assets/logo/logo_bl.png",
          height: 32,
          errorBuilder: (context, error, stackTrace) {
            return const Text(
              "InventIT",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
                color: Color(0xFF2F80ED),
              ),
            );
          },
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _form,
            child: ListView(
              children: [
                const SizedBox(height: 10),
                const Text(
                  "Edit Item",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 20),

                // Upload photo circle
                Center(
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.grey.shade200,
                        backgroundImage: _photoPath != null
                            ? FileImage(File(_photoPath!))
                            : null,
                        child: _photoPath == null
                            ? const Icon(Icons.image,
                                size: 40, color: Colors.grey)
                            : null,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: InkWell(
                          onTap: _pickImage,
                          child: const CircleAvatar(
                            radius: 16,
                            backgroundColor: Color(0xFF2F80ED),
                            child: Icon(Icons.edit,
                                color: Colors.white, size: 16),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // Item ID
                TextFormField(
                  initialValue: widget.item.id,
                  readOnly: true,
                  decoration: _inputStyle("Item ID"),
                ),
                const SizedBox(height: 15),

                // Item Name
                TextFormField(
                  controller: _name,
                  decoration: _inputStyle("Item Name"),
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 15),

                // Category
                DropdownButtonFormField<String>(
                  value: _category,
                  items: const [
                    DropdownMenuItem(value: 'Mouse', child: Text('Mouse')),
                    DropdownMenuItem(value: 'Printer', child: Text('Printer')),
                    DropdownMenuItem(value: 'Earphone', child: Text('Earphone')),
                    DropdownMenuItem(value: 'Keyboard', child: Text('Keyboard')),
                    DropdownMenuItem(value: 'Monitor', child: Text('Monitor')),
                    DropdownMenuItem(value: 'Computer', child: Text('Computer')),
                  ],
                  onChanged: (v) => setState(() => _category = v!),
                  decoration: _inputStyle("Category"),
                ),
                const SizedBox(height: 15),

                // Stock
                TextFormField(
                  controller: _stock,
                  keyboardType: TextInputType.number,
                  decoration: _inputStyle("Stock"),
                  validator: (v) =>
                      (v == null || v.isEmpty) ? 'Required' : null,
                ),
                const SizedBox(height: 25),

                // Save Button
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF2F80ED),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      "Save",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Delete Button
                TextButton.icon(
                  onPressed: _delete,
                  icon: const Icon(Icons.delete, color: Colors.red),
                  label: const Text(
                    "Delete",
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputStyle(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      contentPadding:
          const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
