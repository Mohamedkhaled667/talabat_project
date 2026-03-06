import 'package:flutter/material.dart';

import '../order_tracking/order_tracking_screen.dart';

class OrdersListView extends StatelessWidget {
  const OrdersListView({super.key});

  static const _avatarAsset = 'assets/images/Ellipse 375.png';

  @override
  Widget build(BuildContext context) {
    final orders = List<_OrderCardModel>.generate(
      8,
      (i) => _OrderCardModel(
        orderCode: '#54555${i + 1}',
        restaurantName: 'اسم المطعم',
        dateTimeLabel: '15/1/2024 الساعة 12:30 م',
      ),
    );

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16 + 90),
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final item = orders[index];
        return _OrderCard(
          model: item,
          avatarAsset: _avatarAsset,
          onAccept: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('تم قبول ${item.orderCode}')),
            );
          },
          onReject: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('تم رفض ${item.orderCode}')),
            );
          },
        );
      },
    );
  }
}

class _OrderCardModel {
  final String orderCode;
  final String restaurantName;
  final String dateTimeLabel;

  const _OrderCardModel({
    required this.orderCode,
    required this.restaurantName,
    required this.dateTimeLabel,
  });
}

class _OrderCard extends StatelessWidget {
  final _OrderCardModel model;
  final String avatarAsset;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const _OrderCard({
    required this.model,
    required this.avatarAsset,
    required this.onAccept,
    required this.onReject,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => OrderTrackingScreen.demo(),
            ),
          );
        },
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: const [
              BoxShadow(
                color: Color(0x14000000),
                blurRadius: 18,
                offset: Offset(0, 10),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
            child: Column(
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: const Color(0xffF8F9FB),
                      backgroundImage: AssetImage(avatarAsset),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            'كود الطلب: ${model.orderCode}',
                            style: const TextStyle(
                              color: Color(0xFF3B3B3B),
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          const SizedBox(height: 6),
                          Text(
                            model.restaurantName,
                            style: const TextStyle(
                              color: Color(0xFFF55540),
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                            textAlign: TextAlign.right,
                          ),
                          const SizedBox(height: 8),
                          Align(
                            alignment: Alignment.centerRight,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              textDirection: TextDirection.rtl,
                              children: [
                                const Icon(
                                  Icons.access_time_rounded,
                                  size: 16,
                                  color: Color(0xFF7D7D7D),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  model.dateTimeLabel,
                                  style: const TextStyle(
                                    color: Color(0xFF9A9A9A),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  textAlign: TextAlign.right,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFF55540),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          onPressed: onAccept,
                          child: const Text(
                            'موافق',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SizedBox(
                        height: 48,
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFBDBDBD)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: onReject,
                          child: const Text(
                            'رفض',
                            style: TextStyle(
                              color: Color(0xFF8B8B8B),
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

