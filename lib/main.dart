import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pemrograman Mobile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const BerandaPage(),
    const AnggotaPage(),
    const VideoPage(),
    const MakananPage(),
    const Center(child: Text('Akun Saya', style: TextStyle(fontSize: 22))),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 3, 195, 48),
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/logo.jpeg',
              height: 32,
            ),
            const SizedBox(width: 10),
            const Text(
              'Citra Cianjur',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color.fromARGB(255, 1, 207, 77),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group),
            label: 'Anggota',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.video_library),
            label: 'Video',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.fastfood),
            label: 'Makanan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Akun',
          ),
        ],
      ),
    );
  }
}

class BerandaPage extends StatelessWidget {
  const BerandaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 70,
            backgroundImage: AssetImage('assets/zahran.jpeg'),
          ),
          const SizedBox(height: 20),
          const Text(
            'Halo, saya Muhammad Zahran Alfikri 👋',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.blueAccent,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          const Text(
            'Saya ngoding kalo ada tugas doang hehe:)',
            style: TextStyle(fontSize: 16),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 25),
          const Text(
            'Hobi Saya:',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 10),
          Column(
            children: const [
              ListTile(
                leading: Icon(Icons.computer, color: Colors.blueAccent),
                title: Text('Menjelajah algoritma tentang pemrograman'),
              ),
              ListTile(
                leading: Icon(Icons.sports_soccer, color: Colors.green),
                title: Text('Bermain volley dan badminton'),
              ),
              ListTile(
                leading: Icon(Icons.music_note, color: Colors.purple),
                title: Text('Mendengarkan musik dan menyanyi'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class AnggotaPage extends StatelessWidget {
  const AnggotaPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> anggota = [
      {
        'nama': 'Muhammad Zahran Alfikri',
        'npm': '5520123028',
        'foto': 'assets/zahran.jpeg',
      },
      {
        'nama': 'Vinna Laila Luqiana',
        'npm': '5520123039',
        'foto': 'assets/vinna.jpeg',
      },
      {
        'nama': 'Ikhsan Maulana',
        'npm': '5520123017',
        'foto': 'assets/isan.jpeg',
      },
      {
        'nama': 'Wanda Alya Maharani',
        'npm': '5520123040',
        'foto': 'assets/wanda.jpeg',
      },
      {
        'nama': 'Agustya Dwi Prasetya',
        'npm': '5520123007',
        'foto': 'assets/agus.jpeg',
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: anggota.length,
      itemBuilder: (context, index) {
        final data = anggota[index];
        return Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          elevation: 4,
          margin: const EdgeInsets.symmetric(vertical: 10),
          child: ListTile(
            leading: CircleAvatar(
              radius: 30,
              backgroundImage: AssetImage(data['foto']!),
            ),
            title: Text(
              data['nama']!,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            subtitle: Text('NPM: ${data['npm']}'),
            trailing: const Icon(Icons.star, color: Colors.blueAccent),
          ),
        );
      },
    );
  }
}

class VideoPage extends StatelessWidget {
  const VideoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> videos = [
      {
        'title': 'Ultraman Gaia',
        'thumbnail': 'assets/ultraman1.jpg',
        'url': 'https://www.youtube.com/watch?v=1GVZSSdK7F4&list=PLjS-VN2oKCuDTAGIId4VR2o6I9MBPJAQ4'
      },
      {
        'title': 'Ultraman Cosmos',
        'thumbnail': 'assets/ultra_cosmos.jpg',
        'url': 'https://www.youtube.com/watch?v=edEWhw5jhOI&list=PLjS-VN2oKCuAlkP66oDYDjGxlYjYBZIiU'
      },
      {
        'title': 'Ultraman Nexus',
        'thumbnail': 'assets/ultra_nexus.jpg',
        'url': 'https://www.youtube.com/watch?v=WWXPIXvbwDg&list=PLjS-VN2oKCuAcKFS93_rHrnNaLZaDD1pd'
      },
      {
        'title': 'Ultraman Max',
        'thumbnail': 'assets/ultra_max.jpg',
        'url': 'https://www.youtube.com/watch?v=VEj5Q64rqlo&list=PLjS-VN2oKCuC6gMzk1Q4EXBf-FEMKVJK3'
      },
      {
        'title': 'Ultraman Mebius',
        'thumbnail': 'assets/ultra_mebius.jpg',
        'url': 'https://www.youtube.com/watch?v=-dg6qFLUTOs&list=PLjS-VN2oKCuAIem0pbq7luIPdQM_KXsEM'
      },
      {
        'title': 'Ultraman Zero',
        'thumbnail': 'assets/ultra_zero.jpg',
        'url': 'https://www.youtube.com/watch?v=zyVOZ9Fryaw'
      },
      {
        'title': 'Ultraman Ginga',
        'thumbnail': 'assets/ultra_ginga.jpg',
        'url': 'https://www.youtube.com/watch?v=Rhv0voTFJHE'
      },
      {
        'title': 'Ultraman Orb',
        'thumbnail': 'assets/ultra_orb.jpg',
        'url': 'https://www.youtube.com/watch?v=1I3BiF90tC8&list=PLKKA6qQ-NbP5scj5A9Xz57gLX04zAYthe'
      },
      {
        'title': 'Ultraman Z',
        'thumbnail': 'assets/ultra_z.jpg',
        'url': 'https://www.youtube.com/watch?v=DnvU3BgDq_Y&list=PLjS-VN2oKCuAodegPWzQUS2yKL_dRBCEO'
      },
      {
        'title': 'Ultraman Arc (2025)',
        'thumbnail': 'assets/ultra_arc.jpg',
        'url': 'https://www.youtube.com/watch?v=1MYermDyYPQ&list=PLjS-VN2oKCuCqSDJZZNlhlf4um_ExGvbI'
      },
    ];

    return Padding(
      padding: const EdgeInsets.all(10),
      child: GridView.builder(
        itemCount: videos.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          final video = videos[index];
          return GestureDetector(
            onTap: () async {
              final Uri url = Uri.parse(video['url']!);
              if (!await launchUrl(url, mode: LaunchMode.externalApplication)) { 
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Gagal membuka video')),
                );
              }
            },
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 4,
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  Expanded(
                    child: Image.asset(video['thumbnail']!, fit: BoxFit.cover, width: double.infinity),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      video['title']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class MakananPage extends StatelessWidget {
  const MakananPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> makanan = [
      {'nama': 'Ikan Bakar Cianjur', 'foto': 'assets/cianjur1.jpg'},
      {'nama': 'Laksa', 'foto': 'assets/cianjur2.jpg'},
      {'nama': 'Sate maranggi', 'foto': 'assets/cianjur3.jpg'},
      {'nama': 'Manisan & Asinan', 'foto': 'assets/cianjur4.jpg'},
      {'nama': 'Tauco', 'foto': 'assets/cianjur5.jpg'},
      {'nama': 'Geco', 'foto': 'assets/cianjur6.jpg'},
      {'nama': 'Tauco Cookies', 'foto': 'assets/cianjur7.jpg'},
      {'nama': 'Roti tan keng cu', 'foto': 'assets/cianjur8.jpg'},
      {'nama': 'Bandrek', 'foto': 'assets/cianjur9.jpg'},
      {'nama': 'Bajigur', 'foto': 'assets/cianjur10.jpg'},
    ];

    return Padding(
      padding: const EdgeInsets.all(10),
      child: GridView.builder(
        itemCount: makanan.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          final item = makanan[index];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            elevation: 4,
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                Expanded(
                  child: Image.asset(item['foto']!, fit: BoxFit.cover, width: double.infinity),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    item['nama']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
