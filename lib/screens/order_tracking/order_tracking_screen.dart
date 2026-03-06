import 'package:flutter/material.dart';

class OrderTrackingScreen extends StatelessWidget {
  final String orderId;
  final String verificationCode;
  final int itemsCount;

  const OrderTrackingScreen({
    super.key,
    required this.orderId,
    required this.verificationCode,
    required this.itemsCount,
  });

  factory OrderTrackingScreen.demo() {
    return const OrderTrackingScreen(
      orderId: '8456156',
      verificationCode: '1973',
      itemsCount: 1,
    );
  }

  static const _primary = Color(0xFFF55540);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'تابع الطلب',
          style: TextStyle(
            color: Color(0xFF2B2B2B),
            fontSize: 18,
            fontWeight: FontWeight.w800,
          ),
        ),
        leading: Padding(
          padding: const EdgeInsetsDirectional.only(start: 12),
          child: _CircleIconButton(
            background: _primary,
            icon: Icons.arrow_forward_rounded,
            iconColor: Colors.white,
            onTap: () => Navigator.of(context).maybePop(),
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsetsDirectional.only(end: 12),
            child: _CircleIconButton(
              background: Colors.transparent,
              icon: Icons.notifications_none_rounded,
              iconColor: Color(0xFF2B2B2B),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
          child: Row(
            textDirection: TextDirection.ltr,
            children: [
              Expanded(
                child: SizedBox(
                  height: 52,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: _primary, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      'إلغاء الطلب',
                      style: TextStyle(
                        color: _primary,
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
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {},
                    child: const Text(
                      'تتبع الطلب',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 6, 16, 16),
        child: Column(
          children: [
            Image.asset(
              'assets/images/cuate.png',
              height: 240,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 10),
            const Text(
              'سيتم توصيل طعامك خلال',
              style: TextStyle(
                color: Color(0xFF7A7A7A),
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            RichText(
              textAlign: TextAlign.center,
              text: const TextSpan(
                style: TextStyle(
                  color: Color(0xFF2B2B2B),
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
                children: [
                  TextSpan(text: '15/20 '),
                  TextSpan(
                    text: 'دقيقة',
                    style: TextStyle(color: _primary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const Divider(height: 1, color: Color(0xFFECECEC)),
            const SizedBox(height: 14),
            const Align(
              alignment: Alignment.centerRight,
              child: Text(
                'معلومات الطلب',
                style: TextStyle(
                  color: Color(0xFF2B2B2B),
                  fontSize: 16,
                  fontWeight: FontWeight.w900,
                ),
                textAlign: TextAlign.right,
              ),
            ),
            const SizedBox(height: 10),
            _OrderSummaryCard(
              title: 'مكرونة بالصوص و قطع بانية حار',
              description:
                  'مكرونة فتتة منذ زمن طويل ويبقى ان المحتوى المقروء صفحة',
              priceLabel: '2.20 د.ك',
              imageAsset: 'assets/images/pasta.png',
            ),
            const SizedBox(height: 14),
            _InfoRow(label: 'رقم التعريف بالطلب', value: '#$orderId'),
            const SizedBox(height: 10),
            _InfoRow(label: 'كود التحقق', value: verificationCode),
            const SizedBox(height: 10),
            _InfoRow(label: 'عدد العناصر', value: '$itemsCount'),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final Color background;
  final IconData icon;
  final Color iconColor;
  final VoidCallback? onTap;

  const _CircleIconButton({
    required this.background,
    required this.icon,
    required this.iconColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 42,
          height: 42,
          child: Center(
            child: Icon(icon, color: iconColor),
          ),
        ),
      ),
    );
  }
}

class _OrderSummaryCard extends StatelessWidget {
  final String title;
  final String description;
  final String priceLabel;
  final String imageAsset;

  const _OrderSummaryCard({
    required this.title,
    required this.description,
    required this.priceLabel,
    required this.imageAsset,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
        padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
        child: Row(
          textDirection: TextDirection.rtl,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                imageAsset,
                width: 86,
                height: 86,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF2B2B2B),
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                    ),
                    textAlign: TextAlign.right,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF8A8A8A),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      height: 1.35,
                    ),
                    textAlign: TextAlign.right,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    priceLabel,
                    style: const TextStyle(
                      color: Color(0xFF2B2B2B),
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      textDirection: TextDirection.ltr,
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF2B2B2B),
            fontSize: 13,
            fontWeight: FontWeight.w800,
          ),
        ),
        const Spacer(),
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF7A7A7A),
            fontSize: 13,
            fontWeight: FontWeight.w800,
          ),
          textAlign: TextAlign.right,
        ),
      ],
    );
  }
}

