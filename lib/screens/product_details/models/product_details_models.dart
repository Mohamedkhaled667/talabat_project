import 'package:equatable/equatable.dart';

enum OptionGroupRequirement { required, optional }

enum OptionGroupSelectionType { single, multi }

class ProductOption extends Equatable {
  final String id;
  final String title;
  final double priceDelta;

  const ProductOption({
    required this.id,
    required this.title,
    required this.priceDelta,
  });

  @override
  List<Object?> get props => [id, title, priceDelta];
}

class ProductOptionGroup extends Equatable {
  final String id;
  final String title;
  final OptionGroupRequirement requirement;
  final OptionGroupSelectionType selectionType;
  final List<ProductOption> options;

  const ProductOptionGroup({
    required this.id,
    required this.title,
    required this.requirement,
    required this.selectionType,
    required this.options,
  });

  @override
  List<Object?> get props => [id, title, requirement, selectionType, options];
}

class ProductDetailsProduct extends Equatable {
  final String id;
  final String title;
  final String description;
  final String imageAsset;
  final double basePrice;
  final String currencyLabel;

  const ProductDetailsProduct({
    required this.id,
    required this.title,
    required this.description,
    required this.imageAsset,
    required this.basePrice,
    required this.currencyLabel,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        imageAsset,
        basePrice,
        currencyLabel,
      ];
}

