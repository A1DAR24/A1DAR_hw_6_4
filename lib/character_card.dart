import 'package:flutter/material.dart';
import 'package:ui/character.dart';

class CharacterCard extends StatelessWidget {
  final Character character;
  const CharacterCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      height: 226,
      margin: const EdgeInsets.only(right: 16, top: 40), 
      child: Stack(
        clipBehavior: Clip.none, 
        children: [
          Container(
            decoration: BoxDecoration(
              color: character.color.withOpacity(0.8),
              borderRadius: BorderRadius.circular(24),
            ),
          ),
          
          // 2. Имя и рейтинг (текст)
          Positioned(
            top: 15,
            left: 15,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(character.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.white)),
                const SizedBox(height: 5),
                _buildRatingTag(character.rating),
              ],
            ),
          ),

          Positioned(
            top: 40, 
            right: 10,
            child: Image.asset(
              character.image,
              height: 220, 
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRatingTag(String rating) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
      child: Text("$rating ⭐", style: const TextStyle(color: Colors.black, fontSize: 12, fontWeight: FontWeight.bold)),
    );
  }
}