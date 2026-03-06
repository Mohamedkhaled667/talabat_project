import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/product_details_bloc.dart';
import '../bloc/product_details_event.dart';
import '../bloc/product_details_state.dart';
import '../models/product_details_models.dart';

String formatPrice(double value, {bool forceTwoDecimals = false}) {
  if (forceTwoDecimals) return value.toStringAsFixed(2);
  final rounded = value.roundToDouble();
  final isWhole = (value - rounded).abs() < 0.000001;
  return isWhole ? rounded.toStringAsFixed(0) : value.toStringAsFixed(2);
}

class SelectionBadge extends StatelessWidget {
  final String label;

  const SelectionBadge({
    required this.label,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE9E4),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFFF55540),
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class QuantityStepper extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const QuantityStepper({
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE9E9E9)),
      ),
      child: Row(
        textDirection: TextDirection.ltr,
        mainAxisSize: MainAxisSize.min,
        children: [
          _StepperButton(
            icon: Icons.add,
            color: const Color(0xFFF55540),
            onTap: onIncrement,
          ),
          const SizedBox(width: 12),
          Text(
            '$quantity',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 12),
          _StepperButton(
            icon: Icons.remove,
            color: const Color(0xFFF55540),
            onTap: onDecrement,
          ),
        ],
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _StepperButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(
        width: 26,
        height: 26,
        child: Center(
          child: Icon(icon, color: color, size: 18),
        ),
      ),
    );
  }
}

class ChoiceTile extends StatelessWidget {
  final String title;
  final double priceDelta;
  final String currencyLabel;
  final bool selected;
  final VoidCallback onTap;

  const ChoiceTile({
    required this.title,
    required this.priceDelta,
    required this.currencyLabel,
    required this.selected,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final priceText =
        '${formatPrice(priceDelta, forceTwoDecimals: true)} $currencyLabel';
    final Color border =
        selected ? const Color(0xFFF55540) : const Color(0xFFE7E7E7);
    final Color fill = selected ? const Color(0xFFF55540) : Colors.transparent;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          textDirection: TextDirection.ltr,
          children: [
            Text(
              priceText,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.right,
            ),
            const SizedBox(width: 12),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: border, width: 2),
                color: fill,
              ),
              child: selected
                  ? const Center(
                      child: Icon(
                        Icons.check,
                        size: 12,
                        color: Colors.white,
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

class OptionGroupSection extends StatelessWidget {
  final ProductOptionGroup group;

  const OptionGroupSection({
    required this.group,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductDetailsBloc, ProductDetailsState>(
      buildWhen: (p, n) =>
          p.singleSelectionsByGroupId != n.singleSelectionsByGroupId ||
          p.multiSelectionsByGroupId != n.multiSelectionsByGroupId,
      builder: (context, state) {
        final badgeLabel = group.requirement == OptionGroupRequirement.required
            ? 'الزامي'
            : 'اختياري';

        return Padding(
          padding: const EdgeInsets.only(bottom: 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                textDirection: TextDirection.ltr,
                children: [
                  SelectionBadge(label: badgeLabel),
                  const Spacer(),
                  Text(
                    group.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                    textAlign: TextAlign.right,
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ...group.options.map((o) {
                final selected =
                    group.selectionType == OptionGroupSelectionType.single
                        ? state.singleSelectionsByGroupId[group.id] == o.id
                        : (state.multiSelectionsByGroupId[group.id] ??
                                const <String>{})
                            .contains(o.id);

                return Column(
                  children: [
                    ChoiceTile(
                      title: o.title,
                      priceDelta: o.priceDelta,
                      currencyLabel: state.product.currencyLabel,
                      selected: selected,
                      onTap: () {
                        final bloc = context.read<ProductDetailsBloc>();
                        if (group.selectionType ==
                            OptionGroupSelectionType.single) {
                          bloc.add(
                            ProductDetailsSingleOptionSelected(
                              groupId: group.id,
                              optionId: o.id,
                            ),
                          );
                        } else {
                          bloc.add(
                            ProductDetailsMultiOptionToggled(
                              groupId: group.id,
                              optionId: o.id,
                            ),
                          );
                        }
                      },
                    ),
                    if (o != group.options.last)
                      const Divider(height: 1, color: Color(0xFFEFEFEF)),
                  ],
                );
              }),
            ],
          ),
        );
      },
    );
  }
}

class ProductDetailsBottomBar extends StatelessWidget {
  final String totalText;
  final int quantity;
  final VoidCallback onAddToCart;

  const ProductDetailsBottomBar({
    required this.totalText,
    required this.quantity,
    required this.onAddToCart,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
        child: Row(
          textDirection: TextDirection.ltr,
          children: [
            Expanded(
              child: SizedBox(
                height: 54,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF55540),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                  ),
                  onPressed: onAddToCart,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Align(
                        alignment: Alignment.center,
                        child: Text(
                          'إضافة إلى السلة',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          totalText,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFFF55540),
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: Text(
                '$quantity',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

