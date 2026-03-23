import 'package:flutter/material.dart';

class SharedFeaturePortal extends StatelessWidget {
  final String title;
  final String userToken;
  final Map<String, dynamic> config;
  // Callback to send data back to the main app
  final Function(Map<String, dynamic>) onActionComplete;

  const SharedFeaturePortal({
    super.key,
    required this.title,
    required this.userToken,
    required this.config,
    required this.onActionComplete,
  });

  @override
  Widget build(BuildContext context) {
    // this is fine
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text("Active Token: ${userToken.substring(0, 5)}..."),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              // Triggering the callback with data
              onActionComplete({
                'status': 'success',
                'timestamp': DateTime.now().toString(),
                'source': 'shared_package',
              });
            },
            child: const Text("Complete Action"),
          ),
        ],
      ),
    );
  }
}
