import 'package:flutter/material.dart';

//=== GROUP NAMES===//
//Emmanuel Magdaraog
//Jopur Jay Montecillo
//Earlryd Bontuyan
//Bon Jefferson Brigoli
//Sertin Jay Jumao-as



void main() {
  runApp(const BrewBeanApp());
}

class BrewBeanApp extends StatelessWidget {
  const BrewBeanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Brew & Bean',
      theme: ThemeData(
        fontFamily: 'Arial',
        scaffoldBackgroundColor: Colors.grey[100],
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // ===== APP BAR =====
      appBar: AppBar(
        backgroundColor: const Color(0xFF8D6E63),
        elevation: 0,

        leading: const Icon(Icons.menu, color: Colors.white),

        title: const Text(
          "BREW & BEAN",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
            color: Colors.white
          ),
        ),
        
        centerTitle: true,
      ),

      // ===== BODY =====
      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            // Good Morning
            const Text(
              "Good Morning,",
              style: TextStyle(
                fontSize: 18,
                color: Colors.brown,
              ),
            ),

            // Ready for a refill
            const Text(
              "Ready for a refill?",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // Coffee Card
            coffeeCard(),

          ],
        ),
      ),

      // ===== FLOATING BUTTON =====
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF8D6E63),

        onPressed: () {},

        icon: const Icon(Icons.add, color: Colors.white),

        label: const Text(
          "Add Coffee",
          style: TextStyle(fontSize: 16, color: Colors.white),
        ),
      ),
    );
  }

  // ===== COFFEE CARD WIDGET =====
  Widget coffeeCard() {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: const Color.fromARGB(99, 243, 216, 203),

        borderRadius: BorderRadius.circular(15),

        // boxShadow: [
        //   BoxShadow(
        //     color: Colors.black.withOpacity(0.1),
        //     blurRadius: 10,
        //     offset: const Offset(0, 5),
        //   ),
        // ],
      ),

      child: Row(
        children: [

          // Coffee Icon
          Container(
            width: 50,
            height: 50,

            // decoration: BoxDecoration(
            //   color: Colors.brown[100],
            //   borderRadius: BorderRadius.circular(12),
            // ),

            child: const Icon(
              Icons.coffee,
              size: 28,
              color: Colors.brown,
            ),
          ),

          const SizedBox(width: 15),

          // Text Column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: const [

                // Coffee Name
                Text(
                  "Caramel Macchiato",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 5),

                // Description
                Text(
                  "Sweet and creamy espresso",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          // Price
          const Text(
            "\$4.50",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(width: 10),

          // Edit Button
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.edit),
          ),

          // Delete Button
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.delete),
          ),
        ],
      ),
    );
  }
}
