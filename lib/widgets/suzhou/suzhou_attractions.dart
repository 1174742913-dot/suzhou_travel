import 'package:flutter/material.dart';

class SuzhouAttractions extends StatelessWidget {
  const SuzhouAttractions({super.key});

  final List<Map<String, String>> attractions = const [
    {
      'name': '拙政园',
      'emoji': '🌿',
      'desc': '中国四大名园之一，苏州最大的古典园林，世界文化遗产。',
      'tag': '世界遗产',
    },
    {
      'name': '虎丘',
      'emoji': '⛰️',
      'desc': '苏州第一名胜，有2500年历史，云岩寺塔是苏州的标志。',
      'tag': '历史古迹',
    },
    {
      'name': '山塘街',
      'emoji': '🛶',
      'desc': '千年历史的水街，感受最authentic的苏州水乡风情。',
      'tag': '水乡古街',
    },
    {
      'name': '留园',
      'emoji': '🏯',
      'desc': '与拙政园齐名，以建筑空间处理精湛著称，世界文化遗产。',
      'tag': '世界遗产',
    },
    {
      'name': '苏州博物馆',
      'emoji': '🏛️',
      'desc': '贝聿铭设计的现代建筑杰作，馆藏丰富的苏州历史文物。',
      'tag': '文化博物',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Text('🗺️', style: TextStyle(fontSize: 24)),
              SizedBox(width: 8),
              Text(
                '代表观光地',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D6B),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          ...attractions.map((a) => _attractionCard(a)).toList(),
        ],
      ),
    );
  }

  Widget _attractionCard(Map<String, String> attraction) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F0E8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2E7D6B).withOpacity(0.2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(attraction['emoji']!, style: const TextStyle(fontSize: 32)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      attraction['name']!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2E7D6B),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        attraction['tag']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  attraction['desc']!,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}