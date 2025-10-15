import 'package:flutter/material.dart';

class HomePage1 extends StatelessWidget {
  const HomePage1({Key? key}) : super(key: key);

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Hi, Dy .', style: TextStyle(color: Colors.white54, fontSize: 14)),
              SizedBox(height: 6),
              Text('Welcome back', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        CircleAvatar(radius: 18, backgroundColor: Colors.white12, child: const Icon(Icons.person, color: Colors.white)),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 44,
      decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(12)),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.white54),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'Search',
                hintStyle: TextStyle(color: Colors.white38),
                border: InputBorder.none,
              ),
            ),
          ),
          const Icon(Icons.filter_list, color: Colors.white54),
        ],
      ),
    );
  }

  Widget _buildActivityCard(BuildContext context, String imageUrl, String title, String subtitle) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.72,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.black26, Colors.black87]),
              ),
            ),
          ),
          Positioned(
            left: 14,
            bottom: 14,
            right: 14,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.event_seat, color: Colors.white70, size: 14),
                    const SizedBox(width: 6),
                    Text(subtitle, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(color: Colors.black38, borderRadius: BorderRadius.circular(20)),
                      child: const Text('Book', style: TextStyle(color: Colors.white, fontSize: 12)),
                    )
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildSmallCard(String title, String subtitle, String imageUrl) {
    return Container(
      width: 130,
      margin: const EdgeInsets.only(right: 12, bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(height: 90, decoration: BoxDecoration(borderRadius: BorderRadius.circular(10), image: DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover))),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 12)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> activities = [
      {'image': 'https://images.unsplash.com/photo-1542204165-78f4910f1c11?auto=format&fit=crop&w=1200&q=80', 'title': 'Avengers - Infinity War', 'subtitle': '1:30 - 2 players'},
      {'image': 'https://images.unsplash.com/photo-1524985069026-dd778a71c7b4?auto=format&fit=crop&w=1200&q=80', 'title': 'Escape Room', 'subtitle': '1:00 - 4 players'},
    ];

    final List<Map<String, String>> smalls = [
      {'image': 'https://images.unsplash.com/photo-1542204165-78f4910f1c11?auto=format&fit=crop&w=800&q=60', 'title': 'Avengers: Infinity War', 'subtitle': '2 hours'},
      {'image': 'https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=800&q=60', 'title': 'Guardians Of The Galaxy', 'subtitle': '2 hours'},
      {'image': 'https://images.unsplash.com/photo-1535909339361-0f6c14b98b58?auto=format&fit=crop&w=800&q=60', 'title': 'Promo Room', 'subtitle': 'Special'},
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text('Home Page')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(child: Text('Navigation')),
            ListTile(title: const Text('Home'), onTap: () => Navigator.pushReplacementNamed(context, '/home1')),
            ListTile(title: const Text('Now Playing'), onTap: () => Navigator.pushNamed(context, '/nowplaying')),
            ListTile(title: const Text('Onboarding'), onTap: () => Navigator.pushNamed(context, '/onboarding')),
            ListTile(title: const Text('Sign In'), onTap: () => Navigator.pushNamed(context, '/signin')),
            ListTile(title: const Text('Sign Up'), onTap: () => Navigator.pushNamed(context, '/signup')),
            ListTile(title: const Text('QR / Ticket'), onTap: () => Navigator.pushNamed(context, '/qr')),
          ],
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 18),
              _buildSearchBar(),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Activities', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('See all', style: TextStyle(color: Colors.white54, fontSize: 13)),
                ],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 220,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: activities.length,
                  itemBuilder: (context, index) {
                    final Map<String, String> a = activities[index];
                    return _buildActivityCard(context, a['image']!, a['title']!, a['subtitle']!);
                  },
                ),
              ),
              const SizedBox(height: 18),
              const Text('Promo & Discount', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(color: Colors.white12, borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: const [
                        Text('30%', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
                        SizedBox(height: 6),
                        Text('OFF CHIL ROOM', style: TextStyle(color: Colors.white54)),
                      ]),
                    ),
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: const DecorationImage(image: NetworkImage('https://images.unsplash.com/photo-1542204165-78f4910f1c11?auto=format&fit=crop&w=800&q=60'), fit: BoxFit.cover),
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Expanded(child: SingleChildScrollView(child: Wrap(children: smalls.map((s) => _buildSmallCard(s['title']!, s['subtitle']!, s['image']!)).toList()))),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: () => Navigator.pushNamed(context, '/nowplaying'), child: const Icon(Icons.play_arrow)),
    );
  }
}