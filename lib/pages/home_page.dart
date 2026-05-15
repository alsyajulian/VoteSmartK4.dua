import 'package:flutter/material.dart';
import 'hasil_page.dart';
import 'profile_page.dart';
import 'detail_kandidat_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool sudahVote = false;

  List kandidat = [
    {
      "nama": "Kandidat 1",
      "jabatan": "Calon Ketua OSIS",
      "visi": "Meningkatkan kedisiplinan dan kreativitas siswa.",
    },

    {
      "nama": "Kandidat 2",
      "jabatan": "Calon Ketua MPK",
      "visi": "Menjadikan sekolah lebih aktif dan inovatif.",
    },

    {
      "nama": "Kandidat 3",
      "jabatan": "Calon Ketua Organisasi",
      "visi": "Membuat lingkungan sekolah lebih kompak.",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("VoteSmart4"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Properti style diletakkan di dalam Text
              const Text(
                "Pilih Kandidat",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              // SizedBox dan button dipisah menjadi elemen mandiri di dalam Column
              const SizedBox(height: 15),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HasilPage(),
                      ),
                    );
                  },
                  child: const Text("Lihat Hasil Voting"),
                ),
              ),

              const SizedBox(height: 25),

              ...kandidat.map((item) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: kandidatCard(
                    context,
                    item["nama"] ?? "",
                    item["jabatan"] ?? "",
                    item["visi"] ?? "",
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(

        currentIndex: 0,

        onTap: (index) {

          // HOME
          if (index == 0) {

            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (context) => const HomePage(),
              ),
            );

          }

          // HASIL
          else if (index == 1) {

            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (context) => const HasilPage(),
              ),
            );

          }

          // PROFILE
          else if (index == 2) {

            Navigator.push(
              context,

              MaterialPageRoute(
                builder: (context) => const ProfilePage(),
              ),
            );

          }

        },

        items: const [

          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: "Hasil",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: "Profile",
          ),

        ],
      ),
    );
  }

  Widget kandidatCard(
    BuildContext context,
    String nama,
    String jabatan,
    String visi,
  ) {
    return GestureDetector(

      onTap: () {

        Navigator.push(
          context,

          MaterialPageRoute(
            builder: (context) => DetailKandidatPage(
              nama: nama,
              jabatan: jabatan,
              visi: visi,
            ),
          ),
        );

      },

      child: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            color: Colors.black.withOpacity(0.1),
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: CircleAvatar(
              radius: 45,
              backgroundColor: Colors.blue[100],
              child: const Icon(Icons.person, size: 50, color: Colors.blue),
            ),
          ),

          const SizedBox(height: 20),

          Text(
            nama,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 5),

          Text(
            jabatan,
            style: TextStyle(color: Colors.grey[700], fontSize: 16),
          ),

          const SizedBox(height: 15),

          Text(visi, style: const TextStyle(fontSize: 15)),

          const SizedBox(height: 25),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: sudahVote
                  ? null
                  : () {
                      setState(() {
                        sudahVote = true;
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Kamu memilih $nama")),
                      );
                    },
              child: Text(sudahVote ? "Sudah Vote" : "Vote"),
            ),
          ),
        ],
      ),
    ),
    );
  }
}
