import 'package:flutter/material.dart';

class SuzhouFood extends StatelessWidget {
  const SuzhouFood({super.key});

  final List<Map<String, String>> foods = const [
    {
      'name': '松鼠桂鱼',
      'emoji': '🐟',
      'desc': '苏州最具代表性的名菜，外酥里嫩，酸甜可口。',
      'price': '￥98起',
    },
    {
      'name': '大闸蟹',
      'emoji': '🦀',
      'desc': '阳澄湖大闸蟹，蟹黄饱满，鲜美无比，秋季必吃。',
      'price': '￥128起',
    },
    {
      'name': '苏式月饼',
      'emoji': '🥮',
      'desc': '酥皮层层叠叠，馅料丰富，是苏州传统糕点代表。',
      'price': '￥15起',
    },
    {
      'name': '碧螺春茶',
      'emoji': '🍵',
      'desc': '中国十大名茶之一，产于太湖洞庭山，清香幽雅。',
      'price': '￥80起',
    },
    {
      'name': '苏式汤面',
      'emoji': '🍜',
      'desc': '头汤面是苏州人的早餐仪式，浇头丰富，汤底鲜美。',
      'price': '￥25起',
    },
    {
      'name': '桂花糕',
      'emoji': '🍡',
      'desc': '苏州传统点心，桂花香气浓郁，软糯香甜。',
      'price': '￥12起',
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
              Text('🍽️', style: TextStyle(fontSize: 24)),
              SizedBox(width: 8),
              Text(
                '代表美食',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D6B),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.1,
            children: foods.map((f) => _foodCard(f)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _foodCard(Map<String, String> food) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F0E8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2E7D6B).withOpacity(0.2)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(food['emoji']!, style: const TextStyle(fontSize: 36)),
          const SizedBox(height: 8),
          Text(
            food['name']!,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            food['desc']!,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, color: Colors.black54),
          ),
          const SizedBox(height: 6),
          Text(
            food['price']!,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF2E7D6B),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}