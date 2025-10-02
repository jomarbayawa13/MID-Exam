import 'package:flutter/material.dart';

class home extends StatelessWidget {
  // List of image URLs
  final List<String> imageUrls = [
    'https://thegoldenlamb.com/wp-content/uploads/2023/07/cappuccino-definition.jpg',
    'https://tse3.mm.bing.net/th/id/OIP.J13Dec-fSzoNpjj8OxXzWwHaHa?rs=1&pid=ImgDetMain&o=7&rm=3',
    'https://tse1.explicit.bing.net/th/id/OIP.rUYr8FsfIoAHbjNKVPLPNAHaHM?rs=1&pid=ImgDetMain&o=7&rm=3',
  ];


  final String descriptionText =
      'Explore the rich and diverse world of coffee. From the robust intensity of a dark roast to the delicate notes of a single-origin brew, there is a perfect cup for every palate. Discover different types of coffee beans, brewing methods, and the unique characteristics that make each variety special.';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Different Kinds of Coffee',
          style: TextStyle(
            fontSize: 24.0,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.brown[700],
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: imageUrls.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                  child: Card(
                    elevation: 4.0,
                    clipBehavior: Clip.antiAlias,
                    child: Image.network(
                      imageUrls[index],
                      height: 400,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          height: 300,
                          width: double.infinity,
                          color: Colors.grey[200],
                          child: Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                  : null,
                            ),
                          ),
                        );
                      },
                      errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
                        return Container(
                          height: 300,
                          width: double.infinity,
                          color: Colors.grey[200],
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.error_outline, color: Colors.red, size: 40),
                                SizedBox(height: 8),
                                Text('Could not load image', style: TextStyle(color: Colors.red)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              descriptionText,
              style: TextStyle(fontSize: 18.0,
              fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }
}