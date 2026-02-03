import 'package:flutter/material.dart';

class SavedLocationsPage extends StatelessWidget {
  const SavedLocationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          'Saved Locations',
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
