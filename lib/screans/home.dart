import 'package:flutter/material.dart';
import 'package:space_sreen_c15/utils/app_assets_image.dart';
import 'planet_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  static const String routeName = 'HomeScreen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final planets = [
    {
      'name': 'Earth',
      'image': AppAssets.planetEarth,
    },
    {
      'name': 'Mercury',
      'image': AppAssets.planetMercury,
    },
  ];

  void nextPlanet() {
    setState(() {
      currentIndex = (currentIndex + 1) % planets.length;
    });
  }

  void prevPlanet() {
    setState(() {
      currentIndex =
          (currentIndex - 1 + planets.length) % planets.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    var planet = planets[currentIndex];
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 10),
              child: Text(
                'Explore',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Which planet\nwould you like to explore?',
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Center(
                child: Image.asset(
                  planet['image']!,
                  height: 500,
                ),
              ),
            ),
            Text(
              planet['name']!,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: prevPlanet,
                  icon: const Icon(Icons.arrow_back, color: Colors.red, size: 30,),
                ),
                const SizedBox(width: 300),
                IconButton(
                  onPressed: nextPlanet,
                  icon: const Icon(Icons.arrow_forward, color: Colors.red , size: 30,),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding:
                const EdgeInsets.symmetric(horizontal: 142, vertical: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  PlanetDetailsScreen.routeName,
                  arguments: planet['name'],
                );
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Explore ${planet['name']}' , style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),),
                  const SizedBox(width: 10),
                  const Icon(Icons.arrow_forward),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
