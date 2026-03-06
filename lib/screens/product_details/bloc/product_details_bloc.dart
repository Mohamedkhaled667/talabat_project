import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/product_details_models.dart';
import 'product_details_event.dart';
import 'product_details_state.dart';

class ProductDetailsBloc extends Bloc<ProductDetailsEvent, ProductDetailsState> {
  ProductDetailsBloc({
    required ProductDetailsProduct product,
    required List<ProductOptionGroup> groups,
    int initialQuantity = 1,
  }) : super(_initialState(
          product: product,
          groups: groups,
          initialQuantity: initialQuantity,
        )) {
    on<ProductDetailsQuantityIncremented>((event, emit) {
      emit(state.copyWith(quantity: state.quantity + 1));
    });

    on<ProductDetailsQuantityDecremented>((event, emit) {
      final next = state.quantity - 1;
      emit(state.copyWith(quantity: next < 1 ? 1 : next));
    });

    on<ProductDetailsSingleOptionSelected>((event, emit) {
      final nextSingles = Map<String, String?>.from(state.singleSelectionsByGroupId)
        ..[event.groupId] = event.optionId;
      emit(state.copyWith(singleSelectionsByGroupId: nextSingles));
    });

    on<ProductDetailsMultiOptionToggled>((event, emit) {
      final nextMultis = <String, Set<String>>{};
      for (final entry in state.multiSelectionsByGroupId.entries) {
        nextMultis[entry.key] = Set<String>.from(entry.value);
      }

      final set = nextMultis[event.groupId] ?? <String>{};
      if (set.contains(event.optionId)) {
        set.remove(event.optionId);
      } else {
        set.add(event.optionId);
      }
      nextMultis[event.groupId] = set;

      emit(state.copyWith(multiSelectionsByGroupId: nextMultis));
    });
  }

  static ProductDetailsState _initialState({
    required ProductDetailsProduct product,
    required List<ProductOptionGroup> groups,
    required int initialQuantity,
  }) {
    final singles = <String, String?>{};
    final multis = <String, Set<String>>{};

    for (final group in groups) {
      if (group.selectionType == OptionGroupSelectionType.single) {
        if (group.requirement == OptionGroupRequirement.required &&
            group.options.isNotEmpty) {
          singles[group.id] = group.options.first.id;
        } else {
          singles[group.id] = null;
        }
      } else {
        multis[group.id] = <String>{};
      }
    }

    return ProductDetailsState(
      product: product,
      groups: groups,
      quantity: initialQuantity < 1 ? 1 : initialQuantity,
      singleSelectionsByGroupId: singles,
      multiSelectionsByGroupId: multis,
    );
  }
}

