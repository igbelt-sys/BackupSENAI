import 'package:flutter/material.dart';

class IntroBannerWidget extends StatelessWidget {
  const IntroBannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.green.shade300, Colors.lightGreen.shade200],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Column(
        children: [
          _IntroLogoWidget(),
          SizedBox(height: 8),
          Text(
            'EcoTrack',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Acompanhe seus habitos sustentaveis e veja seu impacto positivo no planeta.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _IntroLogoWidget extends StatelessWidget {
  const _IntroLogoWidget();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 150,
      height: 150,
      child: Image.asset('logosustentavelecotrack.png', fit: BoxFit.contain),
    );
  }
}
