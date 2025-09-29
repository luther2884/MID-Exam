import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Display the logo from the URL with error handling
          Image.network(
            'https://grc.edu.ph/wp-content/uploads/2023/11/Welcome-to-GRC-3-min-1.png',
            height: 150,  // Adjust the size of the logo
            width: 150,   // Adjust the size of the logo
            fit: BoxFit.contain,  // Ensures the logo is contained within the bounds

            // Add a loading builder to show a placeholder while the image is loading
            loadingBuilder: (context, child, progress) {
              if (progress == null) {
                return child;  // Return the child image when it is ready
              } else {
                return Center(
                  child: CircularProgressIndicator(),
                );  // Show loading spinner while the image is loading
              }
            },

            // Add an error builder to handle image load failure
            errorBuilder: (context, error, stackTrace) {
              return Center(
                child: Text('Failed to load image', style: TextStyle(fontSize: 16, color: Colors.red)),
              );  // Show error message if the image fails to load
            },
          ),
          const SizedBox(height: 20),
          const Text(
            'WELCOME TO GLOBAL RECIPROCAL COLLEGES!',
            style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          const Text(
            'A global community of excellent individuals with values.',
            style: TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}
