import 'package:flutter/material.dart';


class CoffeeStepProcedure {
  final String imageUrl;
  final String coffeeName;
  final List<String> steps;

  CoffeeStepProcedure({
    required this.imageUrl,
    required this.coffeeName,
    required this.steps,
  });
}

class step extends StatelessWidget {
  step({Key? key}) : super(key: key);



  final List<CoffeeStepProcedure> procedures = [
    CoffeeStepProcedure(
      imageUrl: 'https://thegoldenlamb.com/wp-content/uploads/2023/07/cappuccino-definition.jpg', // Example: Cappuccino image
      coffeeName: 'Classic Cappuccino',
      steps: [
        'Grind your coffee beans to a fine consistency, similar to table salt.',
        'Tamp the ground coffee evenly into your espresso machine\'s portafilter.',
        'Pull a double shot of espresso (approx. 25-30 seconds for 60ml).',
        'Steam your milk until it has a velvety microfoam texture and is heated to about 150°F (65°C).',
        'Pour the steamed milk over the espresso, holding back the thicker foam with a spoon initially.',
        'Top with a layer of the remaining milk foam. Dust with cocoa powder if desired.'
      ],
    ),
    CoffeeStepProcedure(
      imageUrl: 'https://tse3.mm.bing.net/th/id/OIP.J13Dec-fSzoNpjj8OxXzWwHaHa?rs=1&pid=ImgDetMain&o=7&rm=3', // Example: Americano image
      coffeeName: 'Simple Americano',
      steps: [
        'Pull a single or double shot of espresso directly into your serving cup.',
        'Heat fresh, filtered water to just off the boil (around 200°F or 93°C).',
        'Gently pour the hot water over the espresso. The typical ratio is 1 part espresso to 2 parts water, but adjust to your preference.',
        'Stir gently if needed. Enjoy immediately.'
      ],
    ),
    CoffeeStepProcedure(
      imageUrl: 'https://tse1.explicit.bing.net/th/id/OIP.rUYr8FsfIoAHbjNKVPLPNAHaHM?rs=1&pid=ImgDetMain&o=7&rm=3',
      coffeeName: 'Delicious Spanish Latte',
      steps: [
        'Prepare a double shot of espresso (approximately 60ml or 2oz) and pour it into your cup.',
        'In a separate pitcher, combine equal parts of whole milk and condensed milk. For a standard cup, try 2oz (60ml) of whole milk and 2oz (60ml) of condensed milk.',
        'Steam the milk and condensed milk mixture using your espresso machine\'s steam wand until it\'s hot and lightly frothy. You\'re not aiming for dense microfoam like a cappuccino, but rather a smooth, creamy texture.',
        'If you don\'t have a steam wand, you can heat the milk mixture in a saucepan over medium-low heat, stirring constantly until hot (do not let it boil). Then, you can use a handheld milk frother to create some texture.',
        'Slowly pour the hot milk and condensed milk mixture over the espresso in your cup.',
        'Stir gently to combine the flavors well.',
        'Enjoy your creamy and sweet Spanish Latte immediately!'
      ],
    ),

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coffee Brewing Steps',
        style: TextStyle(
          color: Colors.white,
        ),
        ),
        backgroundColor: Colors.brown[700],
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: procedures.length,
        itemBuilder: (context, index) {
          final procedure = procedures[index];

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              elevation: 4.0,
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Image.network(
                    procedure.imageUrl,
                    height: 250,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Container(
                        height: 250, width: double.infinity, color: Colors.grey[200],
                        child: Center(child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                              : null,
                        )),
                      );
                    },
                    errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
                      return Container(
                        height: 250, width: double.infinity, color: Colors.grey[200],
                        child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Icon(Icons.error_outline, color: Colors.red, size: 40),
                          SizedBox(height: 8),
                          Text('Could not load image', style: TextStyle(color: Colors.red)),
                        ])),
                      );
                    },
                  ),


                  Padding(
                    padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 8.0),
                    child: Text(
                      procedure.coffeeName,
                      style: TextStyle(
                        fontSize: 20.0,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),


                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: List.generate(procedure.steps.length, (stepIndex) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${stepIndex + 1}. ',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.0,
                                  color: Colors.black54,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  procedure.steps[stepIndex],
                                  style: TextStyle(
                                    fontSize: 16.0,
                                    color: Colors.black87,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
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
