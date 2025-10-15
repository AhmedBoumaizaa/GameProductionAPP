import 'package:flutter/material.dart';

class HomeDashboard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            SizedBox(height: 20),
            _buildSectionTitle('Activities'),
            _buildLargeCard('Avengers: Infinity War', 'assets/avengers.jpg'),
            SizedBox(height: 20),
            _buildSectionTitle('Escape Rooms'),
            _buildHorizontalCards([
              {'title': 'The Secret Room', 'image': 'assets/secret_room.jpg'},
              {'title': 'Air Man', 'image': 'assets/air_man.jpg'},
              {'title': 'Escape Room: The Game', 'image': 'assets/escape_game.jpg'},
            ]),
            SizedBox(height: 20),
            _buildSectionTitle('Promos & Discounts'),
            _buildPromoGrid([
              {'title': '30% Off', 'image': 'assets/popcorn.jpg'},
              {'title': 'Free Ticket: Avengers', 'image': 'assets/avengers_promo.jpg'},
              {'title': 'Buy 1 Get 1: Black Panther', 'image': 'assets/black_panther.jpg'},
              {'title': 'Discount 50%: Doctor Strange', 'image': 'assets/doctor_strange.jpg'},
            ]),
          ],
        ),
      ),
      floatingActionButton: IconButton(
        icon: Icon(Icons.qr_code),
        onPressed: () => Navigator.pushNamed(context, '/qr'),
      ),
    );
  }

  Widget _buildHeader() {
    return Text(
      'Welcome back',
      style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w600),
    );
  }

  Widget _buildLargeCard(String title, String imagePath) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.bottomLeft,
      padding: EdgeInsets.all(12),
      child: Text(
        title,
        style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildHorizontalCards(List<Map<String, String>> items) {
    return SizedBox(
      height: 140,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => SizedBox(width: 12),
        itemBuilder: (context, index) {
          final item = items[index];
          return Container(
            width: 120,
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(item['image']!), fit: BoxFit.cover),
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.bottomCenter,
            padding: EdgeInsets.all(8),
            child: Text(
              item['title']!,
              style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
          );
        },
      ),
    );
  }

  Widget _buildPromoGrid(List<Map<String, String>> promos) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      children: promos.map((promo) {
        return Container(
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(promo['image']!), fit: BoxFit.cover),
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.bottomCenter,
          padding: EdgeInsets.all(8),
          child: Text(
            promo['title']!,
            style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        );
      }).toList(),
    );
  }
}
