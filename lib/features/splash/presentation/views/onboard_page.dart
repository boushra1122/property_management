import 'package:concentric_transition/page_view.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:property_management/core/utils/constants_seedra.dart';
import 'package:property_management/features/splash/presentation/views/widgets/card_planet.dart';
import 'package:property_management/features/splash/presentation/model/card_planet_model.dart';
import 'package:property_management/features/auth/login/presentation/views/login_page.dart';

class OnboardPage extends StatelessWidget {
  OnboardPage({super.key});
  final data = [
    CardPlanetModel(
      title: 'Easily and Quickly',
      subTitle:
          'Discover your dream homes\n easily and quickly\n with the latest property listings.',
      image: AssetImage('assets/image/22.png'),
      backgroundColor: darkGreen2,
      titleColor: Colors.white,
      subTitleColor: Colors.white,
      background: LottieBuilder.asset(
        'assets/animation/Animation - 1748519587489.json',
      ),
    ),
    CardPlanetModel(
      title: 'Search....',
      subTitle: 'Find the perfect property near you',
      image: AssetImage('assets/image/image22.png'),
      backgroundColor: Colors.white,
      titleColor: Colors.black,
      subTitleColor: Colors.black,
      background: LottieBuilder.asset(
        'assets/animation/Animation - 1748519587489.json',
      ),
    ),
    CardPlanetModel(
      title: 'Register Now',
      subTitle: 'Register now and start your residential journey today.',
      image: AssetImage('assets/image/image33.png'),
      backgroundColor: lightGreen2,
      titleColor: Colors.white,
      subTitleColor: Colors.white,
      background: LottieBuilder.asset(
        'assets/animation/Animation - 1748519587489.json',
      ),
    ),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ConcentricPageView(
        colors: data.map((e) => e.backgroundColor).toList(),
        itemCount: data.length,
        itemBuilder: (int index) {
          return CardPlanet(cardPlanetModel: data[index]);
        },
        onFinish: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => LoginPage()),
          );
        },
      ),
    );
  }
}
