import 'package:flutter/material.dart';

class SuzhouIntro extends StatelessWidget {
  const SuzhouIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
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
              Text('🏙️', style: TextStyle(fontSize: 24)),
              SizedBox(width: 8),
              Text(
                '苏州简介',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D6B),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          _infoRow('📍', '位置', '江苏省东南部，长三角腹地'),
          _infoRow('👥', '人口', '约1300万人'),
          _infoRow('🌟', '别称', '人间天堂、东方威尼斯'),
          _infoRow('🏛️', '特色', '古典园林、水乡古镇、丝绸文化'),
          const SizedBox(height: 12),
          const Text(
            '苏州是中国著名的历史文化名城，以精致的园林建筑、悠久的丝绸文化和秀美的水乡风光闻名于世。这里有9处被列入世界文化遗产的古典园林，是江南文化的代表之地。',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black54,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(String emoji, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 8),
          Text(
            '$label：',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Color(0xFF2E7D6B),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ),
        ],
      ),
    );
  }
}