import 'package:equatable/equatable.dart';

abstract class ProductDetailsEvent extends Equatable {
  const ProductDetailsEvent();

  @override
  List<Object?> get props => [];
}

class ProductDetailsQuantityIncremented extends ProductDetailsEvent {
  const ProductDetailsQuantityIncremented();
}

class ProductDetailsQuantityDecremented extends ProductDetailsEvent {
  const ProductDetailsQuantityDecremented();
}

class ProductDetailsSingleOptionSelected extends ProductDetailsEvent {
  final String groupId;
  final String optionId;

  const ProductDetailsSingleOptionSelected({
    required this.groupId,
    required this.optionId,
  });

  @override
  List<Object?> get props => [groupId, optionId];
}

class ProductDetailsMultiOptionToggled extends ProductDetailsEvent {
  final String groupId;
  final String optionId;

  const ProductDetailsMultiOptionToggled({
    required this.groupId,
    required this.optionId,
  });

  @override
  List<Object?> get props => [groupId, optionId];
}

