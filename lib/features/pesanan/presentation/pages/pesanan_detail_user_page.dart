import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:my_ca/core/theme/core_theme.dart';

class PesananDetailUserPage extends StatelessWidget {
  const PesananDetailUserPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CoreTheme.background,
      appBar: AppBar(
        title: const Text('Detail Pesanan', style: TextStyle(fontWeight: FontWeight.bold)),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: CoreTheme.textPrimary),
          onPressed: () => context.pop(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Status Tracking
            Container(
              padding: const EdgeInsets.all(24),
              color: CoreTheme.surface,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   const Text(
                    'Estimasi Tiba',
                    style: TextStyle(color: CoreTheme.textSecondary, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    '15 - 20 Menit',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: const [
                       _StatusStep(
                        icon: Icons.kitchen,
                        label: 'Dimasak',
                        isActive: true,
                        isLast: false,
                      ),
                       _StatusStep(
                        icon: Icons.delivery_dining,
                        label: 'Diantar',
                        isActive: true,
                        isLast: false,
                      ),
                       _StatusStep(
                        icon: Icons.home,
                        label: 'Tiba',
                        isActive: false,
                        isLast: true,
                      ),
                    ],
                  ),
                ],
              ),
            ),
             const SizedBox(height: 16),

            // Driver Info
            Container(
              padding: const EdgeInsets.all(16),
              color: CoreTheme.surface,
              child: Row(
                children: [
                  const CircleAvatar(
                    backgroundImage: AssetImage('assets/images/driver.png'),
                    radius: 24,
                    backgroundColor: Colors.grey,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Budi Santoso',
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text(
                          'B 1234 XYZ • Honda Beat',
                          style: TextStyle(color: CoreTheme.textSecondary),
                        ),
                      ],
                    ),
                  ),
                  CircleAvatar(
                    backgroundColor: CoreTheme.primary.withOpacity(0.1),
                    child: IconButton(
                      icon: const Icon(Icons.chat, color: CoreTheme.primary),
                      onPressed: () => context.push('/chat/detail'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  CircleAvatar(
                    backgroundColor: CoreTheme.primary.withOpacity(0.1),
                    child: IconButton(
                      icon: const Icon(Icons.call, color: CoreTheme.primary),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),
             const SizedBox(height: 16),

            // Order Items
            Container(
              padding: const EdgeInsets.all(16),
              color: CoreTheme.surface,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pesanan Anda',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 16),
                  _buildOrderItem(),
                  _buildOrderItem(),
                  const Divider(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                       Text('Total', style: TextStyle(fontWeight: FontWeight.bold)),
                       Text('Rp 55.000', style: TextStyle(fontWeight: FontWeight.bold, color: CoreTheme.primary)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: CoreTheme.surface,
        child: OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            side: const BorderSide(color: CoreTheme.error),
            foregroundColor: CoreTheme.error,
          ),
          child: const Text('Batalkan Pesanan'),
        ),
      ),
    );
  }

  Widget _buildOrderItem() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: CoreTheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text('1x', style: TextStyle(fontWeight: FontWeight.bold, color: CoreTheme.primary)),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text('Ayam Geprek Spesial', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          const Text('Rp 20.000'),
        ],
      ),
    );
  }
}

class _StatusStep extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final bool isLast;

  const _StatusStep({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Column(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isActive ? CoreTheme.primary : Colors.grey[300],
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: Colors.white, size: 20),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(
                  color: isActive ? CoreTheme.primary : Colors.grey,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          if (!isLast)
            Expanded(
              child: Container(
                height: 2,
                color: isActive ? CoreTheme.primary : Colors.grey[300],
                margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
              ),
            ),
        ],
      ),
    );
  }
}
