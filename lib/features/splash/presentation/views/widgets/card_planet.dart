import 'package:flutter/material.dart';
import 'package:property_management/core/utils/styles.dart';
import 'package:property_management/features/splash/presentation/model/card_planet_model.dart';

class CardPlanet extends StatelessWidget {
  const CardPlanet({super.key, required this.cardPlanetModel});
  final CardPlanetModel cardPlanetModel;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        if (cardPlanetModel.background != null) cardPlanetModel.background!,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            children: [
              const Spacer(flex: 6),
              Flexible(flex: 20, child: Image(image: cardPlanetModel.image)),
              const Spacer(flex: 2),
              Text(
                cardPlanetModel.title.toUpperCase(),
                maxLines: 1,
                style: Styles.styleBold24.copyWith(
                  letterSpacing: 1,
                  color: cardPlanetModel.titleColor,
                ),
              ),
              const Spacer(flex: 1),
              Text(
                cardPlanetModel.subTitle,
                maxLines: 3,
                textAlign: TextAlign.center,
                style: Styles.styleMedium16.copyWith(
                  color: cardPlanetModel.subTitleColor,
                ),
              ),
              const Spacer(flex: 10),
            ],
          ),
        ),
      ],
    );
  }
}
