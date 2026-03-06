import 'package:flutter/material.dart';

class ProductDetailsHeader extends StatelessWidget {
  final double height;
  final String imageAsset;
  final VoidCallback onBack;
  final VoidCallback onBell;

  const ProductDetailsHeader({
    required this.height,
    required this.imageAsset,
    required this.onBack,
    required this.onBell,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      color: const Color(0xFFFFF1F1),
      child: Stack(
        children: [
          Positioned(
            top: 10,
            left: 12,
            child: IconButton(
              onPressed: onBell,
              icon: const Icon(Icons.notifications_none),
            ),
          ),
          Positioned(
            top: 10,
            right: 12,
            child: InkWell(
              onTap: onBack,
              borderRadius: BorderRadius.circular(18),
              child: Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  color: Color(0xFFF55540),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 18,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 260),
                child: Image.asset(
                  imageAsset,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

