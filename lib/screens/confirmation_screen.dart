
import 'package:flutter/material.dart';

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Green Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 40),
            color: const Color(0xFF13EC6D),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(color: Colors.white30, shape: BoxShape.circle),
                  child: const Icon(Icons.check_circle, size: 48, color: Colors.white),
                ),
                const SizedBox(height: 16),
                const Text('CONFIRMED!', style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: Color(0xFF2C3E34))),
                const Text('AL-BARAKAH BUTCHERY', style: TextStyle(letterSpacing: 2, fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black45)),
              ],
            ),
          ),
          
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(40.0),
              child: Column(
                children: [
                  const Text('YOUR TICKET NUMBER', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, letterSpacing: 1.5, fontSize: 14)),
                  const Text('#45', style: TextStyle(fontSize: 140, fontWeight: FontWeight.w900, height: 1.1, color: Color(0xFF2C3E34))),
                  const SizedBox(height: 32),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('6 people ahead', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Color(0xFF2C3E34))),
                      Text('~20 mins wait', style: TextStyle(color: Color(0xFF0DA84E), fontWeight: FontWeight.bold, fontSize: 16)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: const LinearProgressIndicator(
                      value: 0.8,
                      minHeight: 16,
                      backgroundColor: Color(0xFF13EC6D11),
                      color: Color(0xFF13EC6D),
                    ),
                  ),
                  const SizedBox(height: 48),
                  SizedBox(
                    width: double.infinity,
                    height: 84,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF13EC6D),
                        foregroundColor: const Color(0xFF2C3E34),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                        elevation: 10,
                        shadowColor: const Color(0xFF13EC6D).withOpacity(0.3),
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.notifications_active, size: 36),
                      label: const Text('NOTIFY ME', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.location_on, size: 16, color: Colors.grey),
                      SizedBox(width: 4),
                      Text('Block 4, Eid Gah Street, Karachi', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
                    ],
                  ),
                  const SizedBox(height: 24),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Cancel my booking', style: TextStyle(color: Colors.redAccent, fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),
          ),
          
          // Map Placeholder at Bottom
          Container(
            height: 120,
            width: double.infinity,
            foregroundDecoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.white, Colors.white.withOpacity(0)],
              ),
            ),
            child: Image.network(
              'https://lh3.googleusercontent.com/aida-public/AB6AXuALcsH06tOxRZg7gyODeesvDXgn9YO9FeZKgABnV0qKjWqw_CK1ln1B5I7HF-J1g3sASgDuDvBNwWxfIKxawiQyaVf4WRMq0LFi06ePifh6b7DfplmDhRnVIMP_QA_uMiGTglWz2waOzS9cNXlkA7Oglmty0hni_623pZtMt_SfFL83Uy4yJOfknrow_REuAs6i76wEsYGvTsfmc0aI_EPa8tWkK1rwroA5UuBw78tHN3hUs1_9TGHALpnXC8eGDTaoEGvR_hI0To0',
              fit: BoxFit.cover,
              color: Colors.grey.shade400,
              colorBlendMode: BlendMode.saturation,
            ),
          ),
        ],
      ),
    );
  }
}
