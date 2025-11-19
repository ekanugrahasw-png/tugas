import 'package:flutter/material.dart';

/// KombinasiWidget
/// Contoh widget yang mengombinasikan Icon, Button, Image, dan Text
/// menggunakan Row & Column. Siap pakai pada halaman apa pun.
class KombinasiWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imageUrl;
  final IconData leadingIcon;

  const KombinasiWidget({
    Key? key,
    this.title = 'Judul Produk',
    this.subtitle = 'Deskripsi singkat produk atau keterangan lainnya.',
    this.imageUrl = 'https://picsum.photos/200',
    this.leadingIcon = Icons.star_border,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gambar di kiri
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imageUrl,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, progress) {
                  if (progress == null) return child;
                  return SizedBox(
                    width: 100,
                    height: 100,
                    child: Center(
                      child: CircularProgressIndicator(
                        value: progress.expectedTotalBytes != null
                            ? progress.cumulativeBytesLoaded / (progress.expectedTotalBytes ?? 1)
                            : null,
                      ),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 100,
                  height: 100,
                  color: Colors.grey.shade200,
                  child: const Icon(Icons.broken_image, size: 40),
                ),
              ),
            ),

            const SizedBox(width: 12),

            // Kolom dengan teks, icon, dan button
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Bar atas: icon + title + trailing button
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(leadingIcon, color: Colors.orangeAccent),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),

                      // Button kecil di kanan
                      ElevatedButton.icon(
                        onPressed: () {
                          // aksi saat tombol ditekan
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(const SnackBar(content: Text('Tombol detail ditekan')));
                        },
                        icon: const Icon(Icons.info_outline, size: 16),
                        label: const Text('Detail'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          elevation: 2,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Subtitle / deskripsi
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey.shade700),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 12),

                  // Bar bawah: dua tombol dan rating
                  Row(
                    children: [
                      OutlinedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(const SnackBar(content: Text('Tambah ke favorit')));
                        },
                        icon: const Icon(Icons.favorite_border),
                        label: const Text('Favorit'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                        ),
                      ),

                      const SizedBox(width: 8),

                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(
                            context,
                          ).showSnackBar(const SnackBar(content: Text('Beli sekarang')));
                        },
                        child: const Text('Beli'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                        ),
                      ),

                      const Spacer(),

                      Row(
                        children: const [
                          Icon(Icons.star, size: 16, color: Colors.amber),
                          SizedBox(width: 4),
                          Text('4.5', style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Demo page yang menampilkan beberapa KombinasiWidget
class KombinasiDemoPage extends StatelessWidget {
  const KombinasiDemoPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kombinasi Widget Demo')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 12),
        children: const [
          KombinasiWidget(),
          KombinasiWidget(
            title: 'Coffee Beans Premium',
            subtitle: 'Kopi pilihan, panggang medium roast, aroma kuat dan rasa seimbang.',
            imageUrl: 'https://picsum.photos/id/1060/200/200',
            leadingIcon: Icons.coffee_outlined,
          ),
          KombinasiWidget(
            title: 'Headphones X200',
            subtitle: 'Suara jernih, noise-cancelling, nyaman untuk pemakaian lama.',
            imageUrl: 'https://picsum.photos/id/237/200/200',
            leadingIcon: Icons.headset,
          ),
        ],
      ),
    );
  }
}
