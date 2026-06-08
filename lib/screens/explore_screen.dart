import 'package:flutter/material.dart';
import '../data/supabase_service.dart';
import '../models/anime.dart';
import '../widgets/anime_grid_item.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  String _searchQuery = '';
  late Future<List<Anime>> _animesFuture;

  @override
  void initState() {
    super.initState();
    _animesFuture = SupabaseService.getAnimes();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explorar'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  _searchQuery = value.toLowerCase();
                });
              },
              decoration: InputDecoration(
                hintText: 'Buscar animes e mangás...',
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                filled: true,
                fillColor: const Color(0xFF141414),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Anime>>(
              future: _animesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator(color: Colors.orange));
                }
                if (snapshot.hasError || !snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Nenhum anime encontrado.'));
                }
                
                // Filtro local da pesquisa
                final animes = snapshot.data!.where((anime) {
                  return anime.title.toLowerCase().contains(_searchQuery);
                }).toList();

                if (animes.isEmpty) {
                  return Center(child: Text('Nenhum resultado para "$_searchQuery"'));
                }

                return GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    childAspectRatio: 0.65,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: animes.length,
                  itemBuilder: (context, index) {
                    return AnimeGridItem(anime: animes[index]);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
