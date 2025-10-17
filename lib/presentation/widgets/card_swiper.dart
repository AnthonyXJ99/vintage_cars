import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:vintaje_cars/models/custom_card.dart';
import 'package:vintaje_cars/presentation/screens/details_screen.dart';
import 'package:vintaje_cars/presentation/widgets/glassmorphic_card.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:animate_do/animate_do.dart';
import 'package:animations/animations.dart';

class CardSwiper extends StatelessWidget {
  const CardSwiper({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CustomCard> cards = [
      CustomCard(
        title: 'Ferrari F40 LM',
        description: 'A classic Italian sports car.',
        image: 'assets/1989_ferrari_f40_lm.glb',
      ),

      CustomCard(
        title: 'Beetle Fusca',
        description: 'A classic German car.',
        image: 'assets/beetlefusca_version_2.glb',
      ),
      CustomCard(
        title: 'Mustang 1965',
        description: 'An iconic American muscle car.',
        image: 'assets/car_mustang_1965_.glb',
      ),
      CustomCard(
        title: 'Porsche 911 Turbo',
        description: 'A classic German sports car.',
        image: 'assets/1975_porsche_911_930_turbo.glb',
      ),
      CustomCard(
        title: 'Chevrolet Camaro',
        description: 'A classic American muscle car.',
        image: 'assets/1970_chevrolet_camaro_pro_touring.glb',
      ),
      CustomCard(
        title: 'Aston Martin DB5',
        description: 'A classic British sports car.',
        image: 'assets/aston_martin_db5.glb',
      ),
    ];

    return Swiper(
      itemBuilder: (BuildContext context, int index) {
        return OpenContainer(
          closedBuilder: (BuildContext _, VoidCallback openContainer) {
            return GestureDetector(
              onTap: openContainer,
              child: FadeIn(
                child: GlassmorphicCard(
                  child: Column(
                    children: [
                      Expanded(child: Flutter3DViewer(src: cards[index].image)),
                      CardInfo(card: cards[index]),
                    ],
                  ),
                ),
              ),
            );
          },
          openBuilder: (BuildContext _, VoidCallback __) {
            return DetailsScreen(card: cards[index]);
          },
        );
      },
      itemCount: cards.length,
      // pagination: const SwiperPagination(),
      control: const SwiperControl(),
    );
  }
}

class CardInfo extends StatelessWidget {
  final CustomCard card;

  const CardInfo({super.key, required this.card});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          Text(
            card.title,
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(color: Colors.black),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4.0),
          Text(
            card.description,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.black),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
