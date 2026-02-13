
import 'package:flutter/material.dart';

class CustomerHomeScreen extends StatelessWidget {
  const CustomerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFF13EC6D).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.storefront, color: Color(0xFF13EC6D)),
            ),
            const SizedBox(width: 12),
            const Text('Eid Butcher Shop', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          children: [
            // Big Booking Button
            InkWell(
              onTap: () => Navigator.pushNamed(context, '/confirmation'),
              borderRadius: BorderRadius.circular(24),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 48),
                decoration: BoxDecoration(
                  color: const Color(0xFF13EC6D),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF13EC6D).withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: Image.network(
                        'https://lh3.googleusercontent.com/aida-public/AB6AXuAxVzkUUMNNLSOZpPZzarWw0OM9xM0KzBT09mZMqmADX_2pbi2NFtfRgM3tjhp5qxsWzyM-UDN0AKYCeFrLos9Q-4IcYwA_3Xr9ULCfb5Yx9dc-2UXKA2nTUm4xNZ0pFcnxGn82msxrQevFodQNYIRt98Cp3KEky6hglyXBPZD_JXuwmQr_sKTewWttBgTcXW4heLTYmc9eIerGLAdDT6FvtHd1V-Ap7T358xRqjCx-360N6J9L6yV4SxlE47hIsuqDHa_De2Fwm_8',
                        width: 80,
                        height: 80,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text('BOOK MY TURN', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
                    const Text('Tap to get a ticket', style: TextStyle(color: Colors.white70, fontSize: 18, fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Status Card
            Container(
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: const Color(0xFF2C3E34),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  const Text('CURRENTLY SERVING', style: TextStyle(color: Color(0xFF13EC6D), fontWeight: FontWeight.bold, letterSpacing: 1.2, fontSize: 14)),
                  const SizedBox(height: 4),
                  const Text('#22', style: TextStyle(color: Colors.white, fontSize: 96, fontWeight: FontWeight.w900, height: 1.1)),
                  Container(
                    margin: const EdgeInsets.only(top: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF13EC6D).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.circle, color: Color(0xFF13EC6D), size: 10),
                        SizedBox(width: 8),
                        Text('LIVE NOW', style: TextStyle(color: Color(0xFF13EC6D), fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 32),
                  const Divider(color: Colors.white10),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _buildMiniStat('WAIT TIME', '45 min'),
                      const SizedBox(width: 16),
                      _buildMiniStat('QUEUE SIZE', '14 left'),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),
            // Helper Info
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF13EC6D).withOpacity(0.1), width: 2),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: Color(0xFF13EC6D), size: 28),
                  SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      'Please stay nearby. We will call your number over the loudspeaker.',
                      style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16, color: Color(0xFF2C3E34)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            TextButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.help_outline),
              label: const Text('Need assistance?', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              style: TextButton.styleFrom(foregroundColor: Colors.grey),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildMiniStat(String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text(label, style: const TextStyle(color: Colors.white60, fontSize: 12, fontWeight: FontWeight.bold)),
            Text(value, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
