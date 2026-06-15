import 'package:flutter/material.dart';

class SuzhouAI extends StatefulWidget {
  const SuzhouAI({super.key});

  @override
  State<SuzhouAI> createState() => _SuzhouAIState();
}

class _SuzhouAIState extends State<SuzhouAI> {
  final TextEditingController _controller = TextEditingController();
  String _answer = '';
  bool _isLoading = false;

  final List<Map<String, String>> _qaList = const [
    {'q': '苏州最好的季节是什么时候？', 'a': '🌸 春季（3-5月）和秋季（9-11月）最佳！春天可以赏园林花卉，秋天可以吃大闸蟹，气候舒适宜人。'},
    {'q': '苏州必吃什么？', 'a': '🦀 必吃阳澄湖大闸蟹、松鼠桂鱼、苏式汤面！早上一定要去尝尝头汤面，是苏州人的传统早餐仪式。'},
    {'q': '苏州园林要几天游完？', 'a': '🌿 建议至少2-3天！第一天拙政园+苏州博物馆，第二天虎丘+留园，第三天可以去周庄或同里古镇。'},
    {'q': '苏州交通方便吗？', 'a': '🚇 非常方便！有地铁、公交、共享单车。从上海坐高铁只需25分钟，是周末出行的热门目的地。'},
  ];

  void _askQuestion(String question) {
    setState(() {
      _isLoading = true;
      _answer = '';
    });

    Future.delayed(const Duration(milliseconds: 800), () {
      String result = '🤖 暂时没有找到相关答案，建议咨询当地旅游局！';
      for (var qa in _qaList) {
        if (question.contains(qa['q']!.substring(0, 4))) {
          result = qa['a']!;
          break;
        }
      }
      setState(() {
        _answer = result;
        _isLoading = false;
      });
    });
  }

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
              Text('🤖', style: TextStyle(fontSize: 24)),
              SizedBox(width: 8),
              Text(
                'AI 旅行助手',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D6B),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          const Text(
            '快速提问：',
            style: TextStyle(fontSize: 14, color: Colors.black54),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _qaList.map((qa) {
              return GestureDetector(
                onTap: () {
                  _controller.text = qa['q']!;
                  _askQuestion(qa['q']!);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F0E8),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: const Color(0xFF2E7D6B).withOpacity(0.3)),
                  ),
                  child: Text(
                    qa['q']!,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF2E7D6B),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    hintText: '输入你的苏州旅行问题...',
                    hintStyle: const TextStyle(fontSize: 13),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                          color: const Color(0xFF2E7D6B).withOpacity(0.3)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                      const BorderSide(color: Color(0xFF2E7D6B)),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () => _askQuestion(_controller.text),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D6B),
                  padding: const EdgeInsets.all(14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('问', style: TextStyle(color: Colors.white)),
              ),
            ],
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.only(top: 16),
              child: Center(child: CircularProgressIndicator(color: Color(0xFF2E7D6B))),
            ),
          if (_answer.isNotEmpty)
            Container(
              margin: const EdgeInsets.only(top: 16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F0E8),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: const Color(0xFF2E7D6B).withOpacity(0.2)),
              ),
              child: Text(
                _answer,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.black87,
                  height: 1.6,
                ),
              ),
            ),
        ],
      ),
    );
  }
}