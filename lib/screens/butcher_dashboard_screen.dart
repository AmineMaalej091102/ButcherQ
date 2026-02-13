
import 'package:flutter/material.dart';

class ButcherDashboardScreen extends StatefulWidget {
  const ButcherDashboardScreen({super.key});

  @override
  State<ButcherDashboardScreen> createState() => _ButcherDashboardScreenState();
}

class _ButcherDashboardScreenState extends State<ButcherDashboardScreen> {
  int servingNum = 41;

  final List<Map<String, String>> upNext = [
    {'id': '#042', 'name': 'Omar Farooq', 'type': 'Standard Cut'},
    {'id': '#043', 'name': 'Zubair Ali', 'type': 'Full Sheep'},
    {'id': '#044', 'name': 'Mustafa Hassan', 'type': 'Bone-in Only'},
    {'id': '#045', 'name': 'Ibrahim Malik', 'type': 'Waiting'},
  ];

  void _callNext() {
    setState(() {
      servingNum++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: AppBar(
        backgroundColor: const Color(0xFF334155),
        foregroundColor: Colors.white,
        toolbarHeight: 100,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Butcher Queue', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 24)),
            Row(
              children: [
                const Icon(Icons.people, color: Color(0xFF13EC6D), size: 18),
                const SizedBox(width: 8),
                Text('14 People Waiting', style: TextStyle(fontSize: 16, color: const Color(0xFF13EC6D), fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF13EC6D).withOpacity(0.2),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFF13EC6D).withOpacity(0.3)),
              ),
              child: const Text('LIVE', style: TextStyle(color: Color(0xFF13EC6D), fontSize: 12, fontWeight: FontWeight.bold)),
            ),
          )
        ],
      ),
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.all(24),
            children: [
              // Now Serving Card
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
                  border: const Border(left: BorderSide(color: Color(0xFF13EC6D), width: 8)),
                ),
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      decoration: const BoxDecoration(
                        color: Color(0xFFF0FFF5),
                        borderRadius: BorderRadius.only(topRight: Radius.circular(24)),
                      ),
                      child: const Text('NOW SERVING', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF2C3E34))),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Row(
                        children: [
                          Container(
                            width: 88,
                            height: 88,
                            decoration: BoxDecoration(
                              color: const Color(0xFF13EC6D),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            alignment: Alignment.center,
                            child: Text('#${servingNum.toString().padLeft(3, '0')}', style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
                          ),
                          const SizedBox(width: 24),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Ahmed Khan', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Color(0xFF2C3E34))),
                              Text('Started 2 mins ago', style: TextStyle(color: Colors.grey, fontSize: 16)),
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 40),
              const Text('UP NEXT', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 2, color: Colors.grey, fontSize: 14)),
              const SizedBox(height: 20),
              ...upNext.map((customer) => _buildQueueItem(customer)).toList(),
              const SizedBox(height: 160),
            ],
          ),
          
          // Bottom Button
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 40),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                border: Border(top: BorderSide(color: Colors.grey.shade200)),
              ),
              child: SizedBox(
                width: double.infinity,
                height: 100,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF13EC6D),
                    foregroundColor: const Color(0xFF2C3E34),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                    elevation: 15,
                    shadowColor: const Color(0xFF0DA84E).withOpacity(0.5),
                  ),
                  onPressed: _callNext,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.notifications_active, size: 36),
                          const SizedBox(width: 16),
                          const Text('CALL NEXT CUSTOMER', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text('Press to Notify #${(servingNum + 1).toString().padLeft(3, '0')}', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black45)),
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildQueueItem(Map<String, String> customer) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: const Color(0xFF334155),
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: Text(customer['id']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(customer['name']!, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF2C3E34))),
                Text(customer['type']!, style: const TextStyle(color: Colors.grey, fontSize: 16)),
              ],
            ),
          ),
          const Icon(Icons.more_vert, color: Colors.grey),
        ],
      ),
    );
  }
}
