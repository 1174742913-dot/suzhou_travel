import 'package:flutter/material.dart';

class SuzhouRoute extends StatelessWidget {
  const SuzhouRoute({super.key});

  final List<Map<String, String>> routes = const [
    {
      'day': 'Day 1',
      'title': '园林古典之旅',
      'emoji': '🌿',
      'items': '拙政园 → 苏州博物馆 → 平江路 → 山塘街夜游',
    },
    {
      'day': 'Day 2',
      'title': '水乡文化之旅',
      'emoji': '🛶',
      'items': '虎丘 → 留园 → 寒山寺 → 石路美食街',
    },
    {
      'day': 'Day 3',
      'title': '古镇体验之旅',
      'emoji': '🏘️',
      'items': '同里古镇 → 周庄 → 阳澄湖大闸蟹',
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
              Text('🗓️', style: TextStyle(fontSize: 24)),
              SizedBox(width: 8),
              Text(
                '推荐旅行路线',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D6B),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          ...routes.map((r) => _routeCard(r)).toList(),
        ],
      ),
    );
  }

  Widget _routeCard(Map<String, String> route) {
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
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF2E7D6B),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              route['day']!,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(route['emoji']!, style: const TextStyle(fontSize: 16)),
                    const SizedBox(width: 4),
                    Text(
                      route['title']!,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  route['items']!,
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
