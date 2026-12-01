// About screen — core item 4th screen + E10 team info.
// Simple labels only.
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('BelanjaTrack — Daily Expense Tracker'),
            Divider(color: Colors.black),
            Text('Topic #6. Shows daily expenses + total per category.'),
            Divider(color: Colors.black),
            Text('Team ERROR404:'),
            Text('1. Imran Hakim bin Mohd Norhisham (2317783) — list + search + sort'),
            Text('2. Nik Muhammad Izzat bin Shamsul Zuhairi (2312511) — detail + delete'),
            Text('3. Ahmad Norzakwan bin Norhardi (2317819) — add/edit form'),
            Text('4. Mohamad Harith Nazmi bin Mohd Jefri (2315437) — shell + storage + about'),
          ],
        ),
      ),
    );
  }
}
