import 'package:flutter/material.dart';
import 'package:space_sreen_c15/utils/app_assets_image.dart';

class PlanetDetailsScreen extends StatelessWidget {
  const PlanetDetailsScreen({super.key});
  static const String routeName = 'PlanetDetailsScreen';

  @override
  Widget build(BuildContext context) {
    final String planetName =
    ModalRoute.of(context)!.settings.arguments as String;

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Colors.red ,),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    planetName,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (planetName == 'Earth')
                Image.asset(AppAssets.planetEarth, height: 500),
              if (planetName == 'Mercury')
                Image.asset(AppAssets.planetMercury, height: 500),
              const SizedBox(height: 20),
              Text(
                '$planetName: Our Blue Marble',
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Earth is the only known planet in the universe that supports life. '
                    'Its unique combination of factors, including liquid water, a breathable atmosphere, '
                    'and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms.',
                style: TextStyle(fontSize: 25 , ),
              ),
              const SizedBox(height: 20),
              const Text(
                'About',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Distance from Sun (km) : 149598026\n'
                    'Length of Day (hours): 23.93\n'
                    'Orbital Period (Earth years): 1\n'
                    'Radius (km): 6371\n'
                    'Mass (Kg): 5.972 × 10^24\n'
                    'Gravity (m/s²): 9.81\n'
                    'Surface Area (km²): 5.10 × 10^8',
                style: TextStyle(fontSize: 25, wordSpacing: 10 , fontWeight: FontWeight.bold,),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
