import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:music_player_ui/theme/app_theme.dart';
import 'package:music_player_ui/widgets/glass_morphism_container.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';

class PlayerScreen extends StatelessWidget {
  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.keyboard_arrow_down, size: 32),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
        centerTitle: true,
        title: const Text('Now Playing', style: TextStyle(fontSize: 16, fontWeight: FontWeight.normal)),
      ),
      body: Stack(
        children: [
          // Background with blurred image
          Positioned.fill(
            child: Image.network(
              'https://picsum.photos/200',
              fit: BoxFit.cover,
              color: Colors.black.withOpacity(0.6),
              colorBlendMode: BlendMode.darken,
            ).animate().fadeIn(duration: 800.ms),
          ),
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 30, sigmaY: 30),
              child: Container(color: Colors.black.withOpacity(0.5)),
            ),
          ),
          
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  // Album Art
                  Expanded(
                    flex: 5,
                    child: Center(
                      child: Hero(
                        tag: 'album_art',
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(32),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.4),
                                blurRadius: 40,
                                offset: const Offset(0, 20),
                              ),
                            ],
                            image: const DecorationImage(
                              image: NetworkImage('https://picsum.photos/200'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 50),
                  
                  // Track Info
                  Expanded(
                    flex: 4,
                    child: Column(
                      children: [
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Starboy',
                                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'The Weeknd • Daft Punk',
                                  style: TextStyle(fontSize: 18, color: AppColors.textSecondary),
                                ),
                              ],
                            ),
                            Icon(Icons.favorite_border, size: 32, color: AppColors.textPrimary),
                          ],
                        ).animate().slideY(begin: 0.2, delay: 200.ms).fadeIn(),
                        
                        const SizedBox(height: 40),
                        
                        // Progress Bar
                        LinearPercentIndicator(
                          lineHeight: 8.0,
                          percent: 0.35,
                          backgroundColor: AppColors.surfaceHighlight,
                          progressColor: AppColors.primary,
                          barRadius: const Radius.circular(4),
                          padding: EdgeInsets.zero,
                        ),
                        const SizedBox(height: 12),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('1:12', style: TextStyle(color: AppColors.textSecondary)),
                            Text('3:50', style: TextStyle(color: AppColors.textSecondary)),
                          ],
                        ),
                        
                        const SizedBox(height: 40),
                        
                        // Controls
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(onPressed: () {}, icon: const Icon(Icons.shuffle, size: 28, color: AppColors.textSecondary)),
                            IconButton(onPressed: () {}, icon: const Icon(Icons.skip_previous, size: 40)),
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.primary,
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.primary.withOpacity(0.4),
                                    blurRadius: 20,
                                    offset: const Offset(0, 10),
                                  ),
                                ],
                              ),
                              child: IconButton(onPressed: () {}, icon: const Icon(Icons.pause, size: 40, color: Colors.white)),
                            ).animate().scale(delay: 300.ms, duration: 400.ms, curve: Curves.elasticOut),
                            IconButton(onPressed: () {}, icon: const Icon(Icons.skip_next, size: 40)),
                            IconButton(onPressed: () {}, icon: const Icon(Icons.repeat, size: 28, color: AppColors.textSecondary)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
