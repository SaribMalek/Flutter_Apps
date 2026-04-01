import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:music_player_ui/theme/app_theme.dart';
import 'package:music_player_ui/widgets/glass_morphism_container.dart';
import 'package:music_player_ui/screens/player_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          // Background Gradient
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF2E1065), // Deep Violet
                    Color(0xFF000000), // Black
                    Color(0xFF0F172A), // Slate 900
                  ],
                ),
              ),
            ),
          ),
          
          SafeArea(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Good Evening',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: AppColors.textSecondary,
                                  ),
                                ),
                                Text(
                                  'Vishal Patel',
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                             CircleAvatar(
                              radius: 24,
                              backgroundColor: AppColors.surfaceHighlight,
                              child: const Icon(Icons.person, color: AppColors.textPrimary),
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),
                        
                        // Search Bar
                        GlassMorphismContainer(
                          child: const TextField(
                            decoration: InputDecoration(
                              hintText: 'Search songs, artists...',
                              hintStyle: TextStyle(color: AppColors.textSecondary),
                              prefixIcon: Icon(Icons.search, color: AppColors.textSecondary),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.all(16),
                            ),
                            style: TextStyle(color: AppColors.textPrimary),
                          ),
                        ),
                        
                        const SizedBox(height: 32),
                        
                        const Text(
                          'Trending Now',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
                        
                        // Trending List
                        SizedBox(
                          height: 200,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            itemCount: 5,
                            itemBuilder: (context, index) {
                              return _TrendingCard(index: index).animate().fadeIn(delay: (100 * index).ms).slideX();
                            },
                          ),
                        ),
                        
                         const SizedBox(height: 32),
                        
                        const Text(
                          'Your Playlist',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 16),
                      ],
                    ),
                  ),
                ),
                
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return ListTile(
                        onTap: () {
                           Navigator.push(context, MaterialPageRoute(builder: (_) => const PlayerScreen()));
                        },
                        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                        leading: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceHighlight,
                            borderRadius: BorderRadius.circular(12),
                            image: const DecorationImage(
                              image: NetworkImage('https://picsum.photos/100'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        title: const Text('Midnight City', style: TextStyle(fontWeight: FontWeight.w600)),
                        subtitle: const Text('M83 • Hurry Up, We\'re Dreaming', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                        trailing: const Icon(Icons.more_vert, color: AppColors.textSecondary),
                      ).animate().fadeIn(delay: (50 * index).ms).slideY(begin: 0.1);
                    },
                    childCount: 10,
                  ),
                ),
                
                const SliverPadding(padding: EdgeInsets.only(bottom: 100)), // Space for bottom player
              ],
            ),
          ),
          
          // Bottom Player Bar
           Positioned(
            left: 24,
            right: 24,
            bottom: 24,
            child: GestureDetector(
               onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (_) => const PlayerScreen()));
               },
              child: GlassMorphismContainer(
                color: AppColors.surfaceHighlight,
                borderRadius: BorderRadius.circular(32),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                       Hero(
                        tag: 'album_art',
                         child: Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Colors.grey[900],
                            borderRadius: BorderRadius.circular(24), // Circular
                             image: const DecorationImage(
                              image: NetworkImage('https://picsum.photos/200'),
                              fit: BoxFit.cover,
                            ),
                          ),
                                                 ),
                       ),
                       const SizedBox(width: 16),
                       const Expanded(
                         child: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Text('Starboy', style: TextStyle(fontWeight: FontWeight.bold)),
                             Text('The Weeknd', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                           ],
                         ),
                       ),
                       IconButton(onPressed: () {}, icon: const Icon(Icons.skip_previous, size: 28)),
                       Container(
                         decoration: const BoxDecoration(
                           shape: BoxShape.circle,
                           color: AppColors.primary,
                         ),
                         child: IconButton(onPressed: () {}, icon: const Icon(Icons.pause, color: Colors.white)),
                       ),
                       IconButton(onPressed: () {}, icon: const Icon(Icons.skip_next, size: 28)),
                    ],
                  ),
                ),
              ),
            ).animate().slideY(begin: 1, duration: 600.ms, curve: Curves.easeOutBack),
          ),
        ],
      ),
    );
  }
}

class _TrendingCard extends StatelessWidget {
  final int index;
  const _TrendingCard({required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: NetworkImage('https://picsum.photos/id/${index + 50}/300/300'),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Album Title $index',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const Text(
            'Artist Name',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
