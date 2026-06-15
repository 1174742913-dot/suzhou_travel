import 'package:flutter/material.dart';
import '../../widgets/suzhou/suzhou_intro.dart';
import '../../widgets/suzhou/suzhou_attractions.dart';
import '../../widgets/suzhou/suzhou_food.dart';
import '../../widgets/suzhou/suzhou_route.dart';
import '../../widgets/suzhou/suzhou_ai.dart';

class SuzhouScreen extends StatelessWidget {
  const SuzhouScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0E8),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: const Color(0xFF2E7D6B),
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                '苏州 · 人间天堂',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF1B5E4F),
                      Color(0xFF2E7D6B),
                    ],
                  ),
                ),
                child: const Center(
                  child: Text(
                    '🏯',
                    style: TextStyle(fontSize: 80),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              children: const [
                SuzhouIntro(),
                SuzhouAttractions(),
                SuzhouFood(),
                SuzhouRoute(),
                SuzhouAI(),
                SizedBox(height: 32),
              ],
            ),
          ),
        ],
      ),
    );
  }
}