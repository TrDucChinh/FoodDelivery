import 'package:flutter/material.dart';
import 'package:food_delivery_app/core/routes/app_routers.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:io';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<Map<String, dynamic>?> getUserData() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return null;

    final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
    return {
      'name': doc.data()?['name'] ?? user.displayName ?? '',
      'bio': doc.data()?['bio'] ?? '',
      'photoURL': user.photoURL,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F6F6),
      body: SafeArea(
        child: Center(
          child: Container(
            height: double.infinity,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: FutureBuilder<Map<String, dynamic>?> (
              future: getUserData(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data == null) {
                  return Center(child: Text('No user data'));
                }
                final data = snapshot.data!;
                final name = data['name'] ?? 'No Name';
                final bio = data['bio'] ?? '';
                final photoURL = data['photoURL'];

                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.grey[600]),
                          onPressed: () {
                            context.pop();
                          },
                        ),
                        Text(
                          "Profile",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                          ),
                        ),
                        CircleAvatar(
                          backgroundColor: Color(0xFFF6F6F6),
                          radius: 18,
                          child: Icon(Icons.more_horiz, color: Colors.grey[600]),
                        ),
                      ],
                    ),
                    SizedBox(height: 10),
                    // Avatar
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Color(0xFFFFC6B3),
                      backgroundImage: photoURL != null
                          ? (photoURL.startsWith('http')
                              ? NetworkImage(photoURL)
                              : FileImage(File(photoURL))) as ImageProvider
                          : null,
                      child: photoURL == null
                          ? Icon(Icons.person, size: 40, color: Colors.white)
                          : null,
                    ),
                    SizedBox(height: 10),
                    // Name & Bio
                    Text(
                      name,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      bio,
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 13,
                      ),
                    ),
                    SizedBox(height: 20),
                    // Personal Info & Addresses
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFF6F8FB),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          ListTile(
                            leading: Icon(Icons.person_outline, color: Colors.orange),
                            title: Text("Personal Info"),
                            trailing: Icon(Icons.chevron_right),
                            onTap: () {
                              context.push(RoutersPath.profile);
                            },
                          ),
                          Divider(height: 1),
                          ListTile(
                            leading: Icon(Icons.map_outlined, color: Colors.indigo),
                            title: Text("Addresses"),
                            trailing: Icon(Icons.chevron_right),
                            onTap: () {},
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    // Other options
                    Container(
                      decoration: BoxDecoration(
                        color: Color(0xFFF6F8FB),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          ListTile(
                            leading: Icon(Icons.shopping_bag_outlined, color: Colors.blue),
                            title: Text("My Order"),
                            trailing: Icon(Icons.chevron_right),
                            onTap: () {
                              context.push(RoutersPath.historyOrder);
                            },
                          ),
                         
                          Divider(height: 1),
                          ListTile(
                            leading: Icon(Icons.help_outline, color: Colors.orange),
                            title: Text("FAQs"),
                            trailing: Icon(Icons.chevron_right),
                            onTap: () {},
                          ),
                          Divider(height: 1),
                          ListTile(
                            leading: Icon(Icons.settings_outlined, color: Colors.indigo),
                            title: Text("Settings"),
                            trailing: Icon(Icons.chevron_right),
                            onTap: () {},
                          ),
                          Divider(height: 1),
                          ListTile(
                            leading: Icon(Icons.logout, color: Colors.red),
                            title: Text("Log Out"),
                            trailing: Icon(Icons.chevron_right),
                            onTap: () {
                              FirebaseAuth.instance.signOut().then((_) {
                                context.go(RoutersPath.login);
                              }).catchError((error) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Error logging out: $error')),
                                );
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}