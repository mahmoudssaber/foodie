import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('About Foodie'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome to Foodie – your ultimate meal discovery and ordering app!',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(
              'With Foodie, you can explore a variety of delicious meals from different restaurants, browse detailed menus, and order your favorite dishes with ease. Whether you\'re craving fast food, healthy meals, or gourmet cuisine, Foodie connects you with the best restaurants near you.',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            Text(
              'Why Choose Foodie?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            _buildFeature('✅ Easy Meal Browsing – Discover meals from different restaurants with high-quality images and detailed descriptions.'),
            _buildFeature('✅ Seamless Ordering – Order your favorite dishes in just a few taps.'),
            _buildFeature('✅ Favorites List – Save your top meals and restaurants for quick access.'),
            _buildFeature('✅ User Reviews & Ratings – Make informed choices with honest customer reviews.'),
            _buildFeature('✅ Secure Payments – Pay safely through multiple payment options.'),
            SizedBox(height: 20),
            Center(
              child: Text(
                'Join Foodie today and experience a smarter way to satisfy your cravings! 🍽️✨',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: Icon(Icons.tiktok,color: Colors.black,),
                    onPressed: () {},
                  ),
                  SizedBox(width: 16),
                  IconButton(
                    icon: Icon(Icons.telegram,color: Colors.blue),
                    onPressed: () {},
                  ),
                  SizedBox(width: 16),
                  IconButton(
                    icon: Icon(Icons.facebook,color: Colors.blue),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeature(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Text(
        text,
        style: TextStyle(fontSize: 16),
      ),
    );
  }
}
