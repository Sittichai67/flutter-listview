import 'package:flutter/material.dart';

class MyListViewApp extends StatelessWidget {
  // 1. Define your data source
  final List<String> items = List.generate(100, (i) => 'Item number $i');

  MyListViewApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], 
      appBar: AppBar(
        title: const Text('ListView 6712732128', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blueAccent, 
        elevation: 2,
      ),
      body: ListView.builder(
        itemCount: items.length,
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16), 
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.only(bottom: 12), 
            decoration: BoxDecoration(
              color: Colors.white, 
              borderRadius: BorderRadius.circular(12), 
              border: Border.all(
                color: Colors.blueAccent.withValues(alpha: 0.2), 
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05), 
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.blueAccent,
                child: Icon(Icons.label, color: Colors.white, size: 20),
              ),
              title: Text(
                items[index],
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              trailing: const Icon(
                Icons.arrow_forward_ios, 
                size: 14, 
                color: Colors.grey,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              onTap: () {
              },
            ),
          );
        },
      ),
    );
  }
}