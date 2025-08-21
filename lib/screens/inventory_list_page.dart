import 'package:flutter/material.dart';
import '../data/inventory_store.dart';
import '../models/inventory_item.dart';
import 'add_item_page.dart';
import 'edit_item_page.dart';
import 'dart:io';

class InventoryListPage extends StatefulWidget {
  const InventoryListPage({super.key});
  @override
  State<InventoryListPage> createState() => _InventoryListPageState();
}

class _InventoryListPageState extends State<InventoryListPage> {
  String _q = '';
  late List<InventoryItem> _items;

  void _reload() {
    _items = InventoryStore.instance.all(_q);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _items = InventoryStore.instance.all();
  }

  Widget _leadingImage(InventoryItem it) {
    if (it.photoPath != null && it.photoPath!.isNotEmpty) {
      try {
        return ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Image.file(File(it.photoPath!), width: 56, height: 56, fit: BoxFit.cover),
        );
      } catch (_) {}
    }
    return CircleAvatar(child: Text(it.name.isNotEmpty ? it.name[0] : '?'));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      minimum: const EdgeInsets.all(16),
      child: Column(
        children: [
          const SizedBox(height: 6),
          Image.asset('assets/logo/logo_bl.png', height: 36),
          const SizedBox(height: 12),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search item',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(icon: const Icon(Icons.clear), onPressed: () { _q = ''; _reload(); }),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(28)),
            ),
            onChanged: (v) { _q = v; _reload(); },
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              FilledButton.icon(
                onPressed: () async {
                  final added = await Navigator.push<bool>(
                    context, MaterialPageRoute(builder: (_) => const AddItemPage()),
                  );
                  if (added == true) _reload();
                },
                icon: const Icon(Icons.add),
                label: const Text('Add New Item'),
              ),
              const SizedBox(width: 8),
              OutlinedButton.icon(
                onPressed: _items.isEmpty ? null : () {
                  InventoryStore.instance.deleteById(_items.first.id);
                  _reload();
                },
                icon: const Icon(Icons.delete, color: Colors.red),
                label: const Text('Delete', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
          const Divider(height: 24),
          Expanded(
            child: _items.isEmpty
                ? const Center(child: Text('No items'))
                : ListView.separated(
                    itemCount: _items.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    itemBuilder: (_, i) {
                      final it = _items[i];
                      return ListTile(
                        leading: _leadingImage(it),
                        title: Text(it.name),
                        subtitle: Text('${it.category} • Stock: ${it.stock}'),
                        onTap: () async {
                          final changed = await Navigator.push<bool>(
                            context, MaterialPageRoute(builder: (_) => EditItemPage(item: it)),
                          );
                          if (changed == true) _reload();
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
