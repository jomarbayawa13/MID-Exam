import 'package:flutter/material.dart';

class about extends StatelessWidget {
  about({Key? key}) : super(key: key);


  final List<Map<String, String>> aboutItems = [
    {
      'imageUrl': 'https://thegoldenlamb.com/wp-content/uploads/2023/07/cappuccino-definition.jpg',
      'description': 'A cappuccino is a coffee drink that today is typically composed of a single, double, or triple espresso shot and hot milk, with the surface topped with foamed milk. Cappuccinos are most often prepared with an espresso machine. The espresso is poured into the bottom of the cup, followed by a similar amount of hot milk which is prepared by heating and texturing the milk using the espresso machine steam wand. The top third of the drink consists of milk foam which is also made using the steam wand. The drink may then be topped with powdered chocolate or cocoa powder.' //cappuccino
    },
    {
      'imageUrl': 'https://tse3.mm.bing.net/th/id/OIP.J13Dec-fSzoNpjj8OxXzWwHaHa?rs=1&pid=ImgDetMain&o=7&rm=3',
      'description': 'Caffè americano , also known as americano or American, is an espresso shot with hot water at a 1:3 to 1:4 ratio, resulting in a drink that retains the complex flavors of espresso, but in a lighter way. Its strength varies with the number of shots of espresso and the amount of water added. The name of the drink may also be written with Italian spelling and diacritics as "caffè americano", or Spanish spelling and diacritics as "café americano".' //americano
    },
    {
      'imageUrl': 'https://tse1.explicit.bing.net/th/id/OIP.rUYr8FsfIoAHbjNKVPLPNAHaHM?rs=1&pid=ImgDetMain&o=7&rm=3',
      'description': 'A Spanish latte is a coffee drink made with espresso and scalded milk, typically using a 1:1 ratio. It’s slightly sweeter and creamier than a traditional latte and often served with sugar. Also known as Café con Leche, it’s a common part of breakfast in Spain and other Spanish-speaking countries.'
    },

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Our Coffee',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
        ),
        backgroundColor: Colors.brown[700],
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: aboutItems.length,
        itemBuilder: (context, index) {
          final item = aboutItems[index];
          final imageUrl = item['imageUrl']!;
          final description = item['description']!;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
            child: Card(
              elevation: 4.0,
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Image.network(
                    imageUrl,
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


                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Text(
                      description,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}


