import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../data/supabase_service.dart';
import '../models/anime.dart';
import '../models/episode.dart';
import '../widgets/release_item.dart';
import '../widgets/episode_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'CRUNCHYROLL',
          style: TextStyle(
            color: Colors.orange,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
            shadows: [Shadow(color: Colors.black, blurRadius: 10)],
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, shadows: [Shadow(color: Colors.black, blurRadius: 10)]),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.bookmark_border, shadows: [Shadow(color: Colors.black, blurRadius: 10)]),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FutureBuilder<List<Anime>>(
              future: SupabaseService.getAnimes(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SizedBox(
                    height: 400,
                    child: Center(child: CircularProgressIndicator()),
                  );
                }
                if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
                  return const SizedBox(
                    height: 400,
                    child: Center(child: Text('Nenhum anime encontrado.')),
                  );
                }
                
                final allAnimes = snapshot.data!;
                final topAnimes = allAnimes.take(3).toList();
                final trendingAnimes = allAnimes.skip(3).toList();

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Hero Carousel
                    CarouselSlider(
                      options: CarouselOptions(
                        height: 500.0,
                        viewportFraction: 1.0,
                        autoPlay: true,
                        autoPlayInterval: const Duration(seconds: 5),
                      ),
                      items: topAnimes.map((anime) {
                        return Builder(
                          builder: (BuildContext context) {
                            return Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.network(
                                  anime.coverUrl,
                                  fit: BoxFit.cover,
                                ),
                                Positioned.fill(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Colors.transparent,
                                          const Color(0xFF0A0A0A).withValues(alpha: 0.2),
                                          const Color(0xFF0A0A0A),
                                        ],
                                        stops: const [0.0, 0.5, 1.0],
                                      ),
                                    ),
                                  ),
                                ),
                                Positioned(
                                  bottom: 40,
                                  left: 20,
                                  right: 20,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        anime.title.toUpperCase(),
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          fontSize: 32,
                                          fontWeight: FontWeight.w900,
                                          letterSpacing: 2,
                                          color: Colors.white,
                                        ),
                                      ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.3),
                                      const SizedBox(height: 16),
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          ElevatedButton.icon(
                                            onPressed: () {},
                                            icon: const Icon(Icons.play_arrow, color: Colors.white),
                                            label: const Text('ASSISTIR'),
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.orange,
                                              foregroundColor: Colors.white,
                                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                                            ),
                                          ),
                                        ],
                                      ).animate().fadeIn(delay: 200.ms, duration: 800.ms).slideY(begin: 0.3),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      }).toList(),
                    ).animate().fadeIn(duration: 600.ms),
                    
                    const SizedBox(height: 16),
                    
                    // Lançamentos
                    if (trendingAnimes.isNotEmpty) ...[
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20.0),
                        child: const Text(
                          'Recomendados',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ).animate().fadeIn().slideX(),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 220,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          itemCount: trendingAnimes.length,
                          itemBuilder: (context, index) {
                            return ReleaseItem(anime: trendingAnimes[index])
                                .animate()
                                .fadeIn(delay: (100 * index).ms)
                                .slideX();
                          },
                        ),
                      ),
                    ]
                  ],
                );
              },
            ),
            
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: const Text(
                'Episódios Recentes',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn().slideX(),
            ),
            const SizedBox(height: 16),
            FutureBuilder<List<Episode>>(
              future: SupabaseService.getRecentEpisodes(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.all(40.0),
                    child: Center(child: CircularProgressIndicator(color: Colors.orange)),
                  );
                }
                if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Nenhum episódio recente.'));
                }
                final episodes = snapshot.data!;
                return ListView.builder(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: episodes.length,
                  itemBuilder: (context, index) {
                    return EpisodeCard(episode: episodes[index])
                        .animate()
                        .fadeIn(delay: (100 * index).ms)
                        .slideY();
                  },
                );
              },
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
