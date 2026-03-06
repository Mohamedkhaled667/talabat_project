import 'package:equatable/equatable.dart';

import '../models/product_details_models.dart';

class ProductDetailsState extends Equatable {
  final ProductDetailsProduct product;
  final List<ProductOptionGroup> groups;
  final int quantity;
  final Map<String, String?> singleSelectionsByGroupId;
  final Map<String, Set<String>> multiSelectionsByGroupId;

  const ProductDetailsState({
    required this.product,
    required this.groups,
    required this.quantity,
    required this.singleSelectionsByGroupId,
    required this.multiSelectionsByGroupId,
  });

  double get unitPrice {
    double total = product.basePrice;

    for (final entry in singleSelectionsByGroupId.entries) {
      final groupId = entry.key;
      final selectedOptionId = entry.value;
      if (selectedOptionId == null) continue;

      final group = groups.firstWhere((g) => g.id == groupId);
      final option = group.options.firstWhere((o) => o.id == selectedOptionId);
      total += option.priceDelta;
    }

    for (final entry in multiSelectionsByGroupId.entries) {
      final groupId = entry.key;
      final selectedOptionIds = entry.value;
      if (selectedOptionIds.isEmpty) continue;

      final group = groups.firstWhere((g) => g.id == groupId);
      for (final optionId in selectedOptionIds) {
        final option = group.options.firstWhere((o) => o.id == optionId);
        total += option.priceDelta;
      }
    }

    return total;
  }

  double get totalPrice => unitPrice * quantity;

  ProductDetailsState copyWith({
    int? quantity,
    Map<String, String?>? singleSelectionsByGroupId,
    Map<String, Set<String>>? multiSelectionsByGroupId,
  }) {
    return ProductDetailsState(
      product: product,
      groups: groups,
      quantity: quantity ?? this.quantity,
      singleSelectionsByGroupId:
          singleSelectionsByGroupId ?? this.singleSelectionsByGroupId,
      multiSelectionsByGroupId:
          multiSelectionsByGroupId ?? this.multiSelectionsByGroupId,
    );
  }

  @override
  List<Object?> get props => [
        product,
        groups,
        quantity,
        singleSelectionsByGroupId,
        multiSelectionsByGroupId,
      ];
}

