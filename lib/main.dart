import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flame/game.dart';
import 'game/star_defender_game.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Lock to portrait mode
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  
  // Hide system UI overlays for fullscreen experience
  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.immersiveSticky,
    overlays: [],
  );
  
  runApp(const StarDefenderApp());
}

class StarDefenderApp extends StatelessWidget {
  const StarDefenderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Star Defender',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late StarDefenderGame game;

  @override
  void initState() {
    super.initState();
    game = StarDefenderGame();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SizedBox(
              width: constraints.maxWidth,
              height: constraints.maxHeight,
              child: GameWidget(
                game: game,
                overlayBuilderMap: {
                  'StartGame': (context, game) => _buildStartGameOverlay(context, game as StarDefenderGame),
                  'GameOver': (context, game) => _buildGameOverOverlay(context, game as StarDefenderGame),
                },
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildStartGameOverlay(BuildContext context, StarDefenderGame game) {
    return Container(
      color: Colors.black.withOpacity(0.9),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '⭐ STAR DEFENDER ⭐',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.cyanAccent,
                shadows: [
                  Shadow(
                    blurRadius: 10.0,
                    color: Colors.cyan,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            const Icon(
              Icons.volume_up,
              size: 64,
              color: Colors.yellowAccent,
            ),
            const SizedBox(height: 20),
            const Text(
              'Click to Start with Sound',
              style: TextStyle(
                fontSize: 24,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                game.startGameWithAudio();
                game.overlays.remove('StartGame');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyanAccent,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 64, vertical: 24),
                textStyle: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              child: const Text('START GAME'),
            ),
            const SizedBox(height: 40),
            const Text(
              'Controls: Arrow Keys or WASD to Move\nSpacebar to Shoot',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.white54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGameOverOverlay(BuildContext context, StarDefenderGame game) {
    final timeLeft = (StarDefenderGame.autoRestartDelay - game.gameOverTimer).ceil();
    
    return Center(
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.8),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.cyanAccent, width: 2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'GAME OVER',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Final Score: ${game.score}',
              style: const TextStyle(
                fontSize: 32,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Level Reached: ${game.level}',
              style: const TextStyle(
                fontSize: 24,
                color: Colors.white70,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Restarting in $timeLeft...',
              style: const TextStyle(
                fontSize: 20,
                color: Colors.yellowAccent,
              ),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                game.overlays.remove('GameOver');
                game.restart();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.cyanAccent,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                textStyle: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              child: const Text('RESTART NOW'),
            ),
          ],
        ),
      ),
    );
  }
}