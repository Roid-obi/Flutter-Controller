import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() {
    return Page1();
  }
}

class Page1 extends State<MainApp> {
  // 1. Data untuk menyimpan status rating (bintang) untuk 12 item.
  // Inisialisasi semua rating di 3 (antara 1-5).
  List<int> itemRatings = List.generate(12, (index) => 3);

  // 2. Fungsi untuk mengubah rating (dari 1 hingga 5)
  void updateRating(int index, int change) {
    setState(() {
      int newRating = itemRatings[index] + change;
      // Memastikan rating tetap antara 1 dan 5
      if (newRating >= 1 && newRating <= 5) {
        itemRatings[index] = newRating;
      }
    });
  }

  // Widget untuk menampilkan ikon bintang berdasarkan rating
  Widget buildStarRating(int rating) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        return Icon(
          // Jika indeks < rating, tampilkan bintang penuh (★), jika tidak, bintang kosong (☆)
          index < rating ? Icons.star : Icons.star_border,
          color: Colors.amber, // Warna bintang
          size: 20,
        );
      }),
    );
  }

  // 3. Modifikasi getData() untuk menyusun konten Container
  List<Container> getData() {
    List<Container> allData = [];
    
    for (int i = 0; i < 12; i++) {
      // no adalah nomor urut 1 sampai 12
      int no = i + 1;
      
      // Tentukan warna latar belakang dengan opacity
      Color containersColor = no % 2 == 0
          ? const Color.fromARGB(117, 255, 255, 255) // Genap
          : Colors.white; // Ganjil

      // Nama file gambar yang diharapkan
      String imageFileName = 'waguri $no.jpg';

      Container data = Container(
        // Tambahkan padding di dalam container agar isinya tidak terlalu rapat
        padding: const EdgeInsets.all(8.0), 
        // Menggunakan Decoration agar dapat mengatur border radius
        decoration: BoxDecoration(
          color: containersColor,
          borderRadius: BorderRadius.circular(8.0), // Border radius untuk estetika
        ),
        
        child: Column(
          // Agar konten mengisi ruang secara vertikal
          crossAxisAlignment: CrossAxisAlignment.stretch, 
          children: <Widget>[
            // BARIS 1: Gambar
            Expanded(
              flex: 3, // Beri bobot lebih untuk gambar
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6.0),
                child: Image.asset(
                  // Ubah ini sesuai lokasi aset gambar Anda
                  'assets/$imageFileName', 
                  fit: BoxFit.cover, // Gambar akan mengisi area
                  // Jika gambar gagal dimuat, tampilkan ikon error
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.broken_image, // Icon gambar kecoret
                        color: Colors.red,
                        size: 50,
                      ),
                    );
                  },
                ),
              ),
            ),
            
            const SizedBox(height: 8), // Spasi kecil
            
            // BARIS 2: Teks Nama
            Text(
              "Waguri $no",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15, 
                fontWeight: FontWeight.bold, 
                color: Color.fromARGB(255, 0, 0, 0)
              ),
            ),
            
            const SizedBox(height: 4), // Spasi kecil
            
            // BARIS 3: Tombol Tambah dan Kurang Bintang
            Expanded(
              flex: 1, // Bobot yang lebih kecil
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  // Tombol Kurang Bintang (Rating -1)
                  ElevatedButton(
                    onPressed: () => updateRating(i, -1), // i adalah indeks (0-11)
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(40, 30),
                      padding: EdgeInsets.zero,
                    ),
                    child: const Text('-', style: TextStyle(fontSize: 18)),
                  ),

                  // Tombol Tambah Bintang (Rating +1)
                  ElevatedButton(
                    onPressed: () => updateRating(i, 1), // i adalah indeks (0-11)
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(40, 30),
                      padding: EdgeInsets.zero,
                    ),
                    child: const Text('+', style: TextStyle(fontSize: 18)),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 4), // Spasi kecil
            
            // BARIS 4: Tampilan Bintang (Rating)
            // Menggunakan rating dari data itemRatings[i]
            buildStarRating(itemRatings[i]), 
          ],
        ),
      );
      allData.add(data);
    }
    return allData;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Mainan Grid')),
        backgroundColor: Colors.blueGrey,
        body: Center(
          child: GridView(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              // Sesuaikan childAspectRatio agar konten Column terlihat rapi
              childAspectRatio: 200 / 300, 
            ),
            children: getData(),
          ),
        ),
      ),
    );
  }
}