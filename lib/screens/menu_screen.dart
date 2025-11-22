// lib/screens/menu_screen.dart
import 'package:flutter/material.dart';
import '../screens/admin_layout.dart';

const String menuRoute = '/menu';

class MenuItemData {
  String name;
  int price;
  String? imagePath;

  MenuItemData({
    required this.name,
    required this.price,
    this.imagePath,
  });
}

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final List<MenuItemData> _menuList = [
    MenuItemData(name: 'Bubur Polos', price: 10000, imagePath: 'assets/images/bubur_polos.png'),
    MenuItemData(name: 'Bubur Ayam Spesial', price: 20000, imagePath: 'assets/images/bubur_ayam.png'),
    MenuItemData(name: 'Bubur Kacang Hijau', price: 15000, imagePath: 'assets/images/bubur_kacang_hijau.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return AdminLayout(
      activeRoute: menuRoute,
      title: 'Menu',
      content: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: () => _showAddMenuDialog(context),
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text(
                  'Tambah Menu',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Grid daftar menu
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 250,
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                ),
                itemCount: _menuList.length,
                itemBuilder: (context, index) =>
                    _buildMenuItemCard(context, _menuList[index], index),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItemCard(BuildContext context, MenuItemData item, int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: InkWell(
        onTap: () => _showEditMenuDialog(context, index),
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              if (item.imagePath != null && item.imagePath!.isNotEmpty)
                Image.asset(item.imagePath!, height: 100, errorBuilder: (c, e, s) => _imageFallback())
              else
                _imageFallback(),
              const SizedBox(height: 10),
              Text(item.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('Rp ${item.price}',
                  style: TextStyle(
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold)),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.redAccent),
                onPressed: () => _deleteMenu(index),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _imageFallback() {
    return Container(
      height: 100,
      width: 100,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: BorderRadius.circular(8),
      ),
      child: const Center(
        child: Icon(Icons.broken_image, size: 40, color: Colors.grey),
      ),
    );
  }

  // ✅ Fix agar menu baru langsung muncul
  void _showAddMenuDialog(BuildContext context) {
    final nameController = TextEditingController();
    final priceController = TextEditingController();
    final imagePathController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: const Text('Tambah Menu Baru'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'Nama Menu'),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: priceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Harga (Rp)'),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: imagePathController,
                  decoration: const InputDecoration(
                    labelText: 'Path gambar (opsional, contoh: assets/images/foo.png)',
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
            ElevatedButton(
              onPressed: () {
                final name = nameController.text.trim();
                final priceText = priceController.text.trim();
                final imagePath = imagePathController.text.trim();

                if (name.isEmpty || priceText.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Nama & harga wajib diisi')));
                  return;
                }

                final price = int.tryParse(priceText);
                if (price == null) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(content: Text('Harga harus angka')));
                  return;
                }

                // simpan menu baru dan update UI
                Navigator.pop(context); // tutup dialog dulu
                setState(() {
                  _menuList.add(MenuItemData(
                      name: name,
                      price: price,
                      imagePath: imagePath.isEmpty ? null : imagePath));
                });

                ScaffoldMessenger.of(context)
                    .showSnackBar(const SnackBar(content: Text('Menu berhasil ditambahkan')));
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  void _showEditMenuDialog(BuildContext context, int index) {
    final menu = _menuList[index];
    final nameController = TextEditingController(text: menu.name);
    final priceController = TextEditingController(text: menu.price.toString());
    final imagePathController = TextEditingController(text: menu.imagePath ?? '');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: const Text('Edit Menu'),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(controller: nameController, decoration: const InputDecoration(labelText: 'Nama Menu')),
                const SizedBox(height: 16),
                TextFormField(controller: priceController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Harga (Rp)')),
                const SizedBox(height: 16),
                TextFormField(controller: imagePathController, decoration: const InputDecoration(labelText: 'Path gambar (optional)')),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
            ElevatedButton(
              onPressed: () {
                final name = nameController.text.trim();
                final priceText = priceController.text.trim();
                final imagePath = imagePathController.text.trim();

                if (name.isEmpty || priceText.isEmpty) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(content: Text('Nama & harga wajib diisi')));
                  return;
                }

                final price = int.tryParse(priceText);
                if (price == null) {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(const SnackBar(content: Text('Harga harus angka')));
                  return;
                }

                Navigator.pop(context);
                setState(() {
                  _menuList[index] = MenuItemData(
                      name: name,
                      price: price,
                      imagePath: imagePath.isEmpty ? null : imagePath);
                });

                ScaffoldMessenger.of(context)
                    .showSnackBar(const SnackBar(content: Text('Menu berhasil diperbarui')));
              },
              child: const Text('Simpan Perubahan'),
            ),
          ],
        );
      },
    );
  }

  void _deleteMenu(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Menu'),
        content: Text('Yakin ingin menghapus "${_menuList[index].name}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _menuList.removeAt(index);
              });
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Menu berhasil dihapus')));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }
}
