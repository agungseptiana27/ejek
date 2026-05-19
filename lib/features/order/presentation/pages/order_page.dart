import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Pesanan',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.green,
          unselectedLabelColor: Colors.grey,
          indicatorColor: Colors.green,
          indicatorWeight: 3,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          tabs: const [
            Tab(text: 'Dalam Proses'),
            Tab(text: 'Riwayat'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildOrderList(isActive: true),
          _buildOrderList(isActive: false),
        ],
      ),
    );
  }

  Widget _buildOrderList({required bool isActive}) {
    final List<Map<String, dynamic>> orders = isActive
        ? [
            {
              'id': 'ORD-20231027-001',
              'restaurant': 'Ayam Geprek Bensu',
              'status': 'Sedang disiapkan',
              'price': 'Rp 45.000',
              'items': '2x Paket Geprek Leleh, 2x Es Teh Manis',
              'date': 'Hari ini, 12:30',
            },
            {
              'id': 'ORD-20231027-002',
              'restaurant': 'Warung Tekko',
              'status': 'Driver menuju lokasi',
              'price': 'Rp 78.000',
              'items': '1x Iga Penyet, 1x Nasi Putih, 1x Es Jeruk',
              'date': 'Hari ini, 13:15',
            },
          ]
        : [
            {
              'id': 'ORD-20231026-001',
              'restaurant': 'Kopi Kenangan',
              'status': 'Selesai',
              'price': 'Rp 38.000',
              'items': '2x Kopi Kenangan Mantan',
              'date': 'Kemarin, 14:00',
            },
            {
              'id': 'ORD-20231025-001',
              'restaurant': 'McDonalds',
              'status': 'Selesai',
              'price': 'Rp 145.000',
              'items': '2x PaNas 1, 1x Big Mac Meal, 1x McFlurry',
              'date': '25 Okt, 19:30',
            },
            {
              'id': 'ORD-20231024-003',
              'restaurant': 'Sate Khas Senayan',
              'status': 'Dibatalkan',
              'price': 'Rp 120.000',
              'items': '2x Sate Ayam, 1x Lontong',
              'date': '24 Okt, 20:15',
            },
          ];

    if (orders.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.receipt_long_outlined,
                size: 80, color: Colors.grey[300]),
            const SizedBox(height: 16),
            Text(
              isActive
                  ? 'Belum ada pesanan aktif'
                  : 'Belum ada riwayat pesanan',
              style: TextStyle(color: Colors.grey[600], fontSize: 16),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        final isCanceled = order['status'] == 'Dibatalkan';

        return GestureDetector(
          onTap: () {
            if (isActive) context.push('/order/detail');
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child:
                            const Icon(Icons.store, color: Colors.green),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  order['restaurant'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  order['price'],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              order['items'],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding:
                                      const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: isCanceled
                                        ? Colors.red[50]
                                        : (isActive
                                            ? Colors.green[50]
                                            : Colors.grey[100]),
                                    borderRadius:
                                        BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    order['status'],
                                    style: TextStyle(
                                      color: isCanceled
                                          ? Colors.red
                                          : (isActive
                                              ? Colors.green
                                              : Colors.grey[700]),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                Text(
                                  order['date'],
                                  style: TextStyle(
                                    color: Colors.grey[500],
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                if (isActive)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                            color: Colors.grey[100]!),
                      ),
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          context.push('/order/detail');
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.green,
                          side: const BorderSide(
                              color: Colors.green),
                        ),
                        child: const Text('Lacak Pesanan'),
                      ),
                    ),
                  )
                else if (!isCanceled)
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                            color: Colors.grey[100]!),
                      ),
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.green,
                          side: const BorderSide(
                              color: Colors.green),
                        ),
                        child: const Text('Pesan Lagi'),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
