import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:ui/character.dart';
import 'package:ui/character_card.dart';

// Предполагаю, что эти импорты у тебя настроены верно
// import 'package:ui/character.dart';
// import 'package:ui/character_card.dart';

class MarioScreen extends StatelessWidget {
  final character = [
    Character(
      name: 'Bulbozavr',
      rating: '4,7',
      image: 'assets/images/bulbozavr.png',
      color: Colors.green,
    ),
    Character(
      name: 'Charizard',
      rating: '4,7',
      image: 'assets/images/charizard.png',
      color: Colors.orange,
    ),
    Character(
      name: "Mario",
      rating: "4,6",
      image: "assets/images/mario.png",
      color: Colors.blueAccent,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121418),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Column(
              children: [
                // --- APP BAR ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildCoinIndicator(270),
                    SizedBox(
                      width: 60,
                      child: Image.asset(
                        "assets/images/logo.png",
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(
                              Icons.videogame_asset,
                              color: Colors.white,
                            ),
                      ),
                    ),
                    _buildNotificationIcon(hasUpdate: true),
                  ],
                ),
                const SizedBox(height: 10),
                Divider(color: Colors.white.withOpacity(0.1)),
                const SizedBox(height: 12),

                // --- КНОПКИ КАТЕГОРИЙ ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Icon(
                      Icons.sports_esports_outlined,
                      color: Color(0xFF7E848F),
                    ),
                    const Text(
                      "Recent",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      "Games",
                      style: TextStyle(color: Color(0xFF5E718D)),
                    ),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E2025),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.live_tv_outlined,
                        color: Color(0xFF5E718D),
                        size: 18,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // --- ГОРИЗОНТАЛЬНЫЙ СПИСОК (Персонажи) ---
                SizedBox(
                  height: 300, // Настрой высоту под свои CharacterCard
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: character.length,
                    itemBuilder: (context, index) {
                      // Здесь вызывай свой виджет CharacterCard
                      return CharacterCard(character: character[index]);
                    },
                  ),
                ),
                const SizedBox(height: 30),

                // --- НИЖНЯЯ КАРТОЧКА (ЭШ) ---
                SizedBox(
                  width: double.infinity,
                  height: 500, // Увеличено, чтобы влезли все скиллы
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // 1. Подложка (Glass)
                      Positioned.fill(
                        top: 40,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(32),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.05),
                                borderRadius: BorderRadius.circular(32),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.1),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // 2. Контент (Текст + Скиллы)
                      Positioned(
                        top: 70,
                        left: 24,
                        right: 140, // Чтобы текст не перекрывал лицо Эша
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Pokemon: Let's\nGo!",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 26,
                                color: Colors.white,
                                height: 1.1,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              "Follow this simple guide on getting started with Pokémon GO!",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withOpacity(0.5),
                              ),
                            ),
                            const SizedBox(height: 20),

                            _buildPlayerStack(),

                            const SizedBox(height: 25),
                            const Text(
                              "Character Skills",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 15),

                            _buildSkillRow(
                              "Remote skills",
                              "67%",
                              0.67,
                              Colors.tealAccent,
                            ),
                            _buildSkillRow(
                              "Close combat",
                              "75%",
                              0.75,
                              Colors.blueAccent,
                            ),
                            _buildSkillRow(
                              "Trophy",
                              "34%",
                              0.34,
                              Colors.orangeAccent,
                            ),
                          ],
                        ),
                      ),

                      // 3. Персонаж (Эш)
                      Positioned(
                        right: -15,
                        bottom: -10,
                        child: Image.asset(
                          'assets/images/ash.png',
                          height: 420,
                          fit: BoxFit.contain,
                          errorBuilder: (context, error, stackTrace) =>
                              const SizedBox(),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40), // Отступ снизу для красоты
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- ВСПОМОГАТЕЛЬНЫЕ ВИДЖЕТЫ ---

  Widget _buildCoinIndicator(int amount) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2025),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Image.asset("assets/images/coins.png"),
          const SizedBox(width: 8),
          Text(
            '$amount',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationIcon({bool hasUpdate = false}) {
    return Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            color: Color(0xFF1E2025),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.notifications_none_outlined,
            color: Colors.white70,
            size: 24,
          ),
        ),
        if (hasUpdate)
          Positioned(
            right: 2,
            top: 2,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: Colors.yellow,
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF121418), width: 2),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildSkillRow(
    String label,
    String value,
    double percent,
    Color color,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.6),
                  fontSize: 12,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: percent,
              backgroundColor: Colors.white.withOpacity(0.1),
              color: color,
              minHeight: 6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayerStack() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.5),
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Text(
            "389+ 👥",
            style: TextStyle(color: Colors.white, fontSize: 11),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 55,
          height: 25,
          child: Stack(
            children: [
              Positioned(left: 0, child: _avatarCircle(Colors.blueGrey)),
              Positioned(left: 15, child: _avatarCircle(Colors.grey)),
              Positioned(left: 30, child: _avatarCircle(Colors.white24)),
            ],
          ),
        ),
        Text(
          "+9 Player",
          style: TextStyle(color: Colors.white.withOpacity(0.4), fontSize: 11),
        ),
      ],
    );
  }

  Widget _avatarCircle(Color color) {
    return Container(
      width: 25,
      height: 25,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFF121418), width: 2),
      ),
    );
  }
}
