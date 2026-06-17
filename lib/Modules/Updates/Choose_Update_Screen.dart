import 'package:flutter/material.dart';
import 'package:meals_app/Modules/Updates/update_image.dart';
import '../../Consts/Components.dart';
import 'Update_Pass.dart';
import 'Update_name.dart';

class UpdateScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "UPDATE",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.green, // Same as the second image's header
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ListTile(
              leading: Icon(Icons.image, color: Colors.green),
              title: Text("Edit Image", style: TextStyle(fontSize: 18.0)),
              onTap: () {
                navigatTo(context, UpdateImagePage());
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.person, color: Colors.green),
              title: Text("Edit Name", style: TextStyle(fontSize: 18.0)),
              onTap: () {
                navigatTo(context, UpdateName());
              },
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.lock, color: Colors.green),
              title: Text("Change Password", style: TextStyle(fontSize: 18.0)),
              onTap: () {
                navigatTo(context, UpdatePass());
              },
            ),
          ],
        ),
      ),
    );
  }
}


