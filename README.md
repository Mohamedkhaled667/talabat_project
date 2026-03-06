# project

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Product Details BLoC (شرح بالعربي)

### ملف `product_details_bloc.dart`

ملف `product_details_bloc.dart` مسؤول عن إدارة منطق شاشة **تفاصيل المنتج** باستخدام نمط **BLoC**. دوره استقبال **الأحداث (Events)** القادمة من الواجهة (زي زيادة الكمية أو اختيار الإضافات)، ثم إنتاج **حالات (States)** جديدة تعبر عن وضع الشاشة الحالي.

- يستورد:
  - `flutter_bloc` لاستخدام كلاس `Bloc`.
  - موديلات المنتج والخيارات من `product_details_models.dart`.
  - تعريف الأحداث من `product_details_event.dart`.
  - تعريف الحالة من `product_details_state.dart`.

الكلاس الرئيسي هو:

```dart
class ProductDetailsBloc extends Bloc<ProductDetailsEvent, ProductDetailsState> {
  ProductDetailsBloc({
    required ProductDetailsProduct product,
    required List<ProductOptionGroup> groups,
    int initialQuantity = 1,
  }) : super(_initialState(
          product: product,
          groups: groups,
          initialQuantity: initialQuantity,
        )) { ... }
}
```

- يستقبل `product`، وقائمة `groups` للخيارات، و `initialQuantity` للكمية الابتدائية.
- يستدعي دالة `_initialState` لإنشاء أول حالة للشاشة، مع تهيئة الكمية والاختيارات الافتراضية.

### التعامل مع الكمية

- **زيادة الكمية**:

```dart
on<ProductDetailsQuantityIncremented>((event, emit) {
  emit(state.copyWith(quantity: state.quantity + 1));
});
```

كل ما ييجي حدث `ProductDetailsQuantityIncremented` (مثلاً من زر +)، يتم إنشاء حالة جديدة بكمية أكبر بواحد.

- **إنقاص الكمية مع حد أدنى = ١**:

```dart
on<ProductDetailsQuantityDecremented>((event, emit) {
  final next = state.quantity - 1;
  emit(state.copyWith(quantity: next < 1 ? 1 : next));
});
```

هنا يتم إنقاص الكمية، لكن لو النتيجة أقل من ١ يتم تثبيتها على ١ حتى لا تصل إلى صفر أو قيمة سالبة.

### اختيار الخيارات (Single / Multi)

- **اختيار خيار واحد في مجموعة (Single)**:

```dart
on<ProductDetailsSingleOptionSelected>((event, emit) {
  final nextSingles = Map<String, String?>.from(state.singleSelectionsByGroupId)
    ..[event.groupId] = event.optionId;
  emit(state.copyWith(singleSelectionsByGroupId: nextSingles));
});
```

هنا يتم تحديث خريطة `singleSelectionsByGroupId` بحيث يكون لكل مجموعة ذات اختيار فردي (`groupId`) خيار واحد مختار (`optionId`). يتم إنشاء نسخة جديدة من الخريطة للحفاظ على الـ immutability ثم إصدار حالة جديدة.

- **تفعيل/إلغاء خيار في مجموعة متعددة (Multi)**:

```dart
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
```

يتم هنا نسخ خريطة الاختيارات المتعددة، ثم التعامل مع مجموعة معينة:

- لو الخيار موجود في الـ `Set` يتم حذفه (إلغاء اختيار).
- لو غير موجود يتم إضافته (اختيار جديد).

وفي النهاية يتم إصدار حالة جديدة بالخريطة المحدّثة.

### إنشاء الحالة الأولية `_initialState`

```dart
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
```

هذه الدالة تبني أول حالة للشاشة:

- تضبط الكمية بحيث لا تقل عن ١.
- تهيئ خرائط الاختيارات:
  - المجموعات الإلزامية ذات الاختيار الفردي تحصل على أول خيار كقيمة افتراضية.
  - المجموعات المتعددة تبدأ بدون أي خيار مختار (مجموعات فارغة).

بهذا الشكل يكون عندك في الـ README شرح عربي واضح لكيف يشتغل `ProductDetailsBloc` مع الكمية والاختيارات في شاشة تفاصيل المنتج.
# talabat_project
