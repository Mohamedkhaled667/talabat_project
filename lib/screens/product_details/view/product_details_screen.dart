import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/product_details_bloc.dart';
import '../bloc/product_details_event.dart';
import '../bloc/product_details_state.dart';
import '../models/product_details_models.dart';
import '../widgets/product_details_widgets.dart';
import '../widgets/product_details_header.dart';

class ProductDetailsScreen extends StatelessWidget {
  final ProductDetailsProduct product;
  final List<ProductOptionGroup> groups;

  const ProductDetailsScreen({
    required this.product,
    required this.groups,
    super.key,
  });

  factory ProductDetailsScreen.demo() {
    const product = ProductDetailsProduct(
      id: 'demo-1',
      title: 'مكرونة بالصوص و قطع بانبه حار',
      description:
          'هناك حقيقة مثبتة منذ زمن طويل وهي أن المحتوى المقروء لصفحة ما سيلي القارئ عن التركيز على الشكل الخارجي للنص أو شكل توضع الفقرات في الصفحة التي يقرأها.',
      imageAsset: 'assets/images/grill.png',
      basePrice: 2.20,
      currencyLabel: 'د.ك',
    );

    const groups = [
      ProductOptionGroup(
        id: 'size',
        title: 'الحجم',
        requirement: OptionGroupRequirement.required,
        selectionType: OptionGroupSelectionType.single,
        options: [
          ProductOption(id: 'single', title: 'سنجل', priceDelta: 0.40),
          ProductOption(id: 'double', title: 'دبل', priceDelta: 0.35),
        ],
      ),
      ProductOptionGroup(
        id: 'addons',
        title: 'الإضافات',
        requirement: OptionGroupRequirement.optional,
        selectionType: OptionGroupSelectionType.multi,
        options: [
          ProductOption(id: 'salad', title: 'سلطة', priceDelta: 4.00),
          ProductOption(id: 'hot', title: 'حار', priceDelta: 3.00),
          ProductOption(id: 'regular', title: 'عادي', priceDelta: 2.00),
        ],
      ),
      ProductOptionGroup(
        id: 'type',
        title: 'النوع',
        requirement: OptionGroupRequirement.required,
        selectionType: OptionGroupSelectionType.single,
        options: [
          ProductOption(id: 'normal', title: 'عادي', priceDelta: 0.00),
          ProductOption(id: 'spicy', title: 'حار', priceDelta: 0.00),
        ],
      ),
    ];

    return const ProductDetailsScreen(product: product, groups: groups);
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: BlocProvider(
        create: (_) => ProductDetailsBloc(product: product, groups: groups),
        child: const _ProductDetailsView(),
      ),
    );
  }
}

class _ProductDetailsView extends StatelessWidget {
  const _ProductDetailsView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductDetailsBloc, ProductDetailsState>(
      builder: (context, state) {
        final headerHeight = _headerHeightFor(context);

        return Scaffold(
          backgroundColor: Colors.white,
          body: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ProductDetailsHeader(
                    height: headerHeight,
                    imageAsset: state.product.imageAsset,
                    onBack: () => Navigator.of(context).pop(),
                    onBell: () {},
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          state.product.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                          textAlign: TextAlign.right,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          state.product.description,
                          style: const TextStyle(
                            fontSize: 12,
                            height: 1.5,
                            color: Color(0xFF8E8E93),
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.right,
                        ),
                        const SizedBox(height: 14),
                        Row(
                          textDirection: TextDirection.ltr,
                          children: [
                            QuantityStepper(
                              quantity: state.quantity,
                              onIncrement: () => context
                                  .read<ProductDetailsBloc>()
                                  .add(const ProductDetailsQuantityIncremented()),
                              onDecrement: () => context
                                  .read<ProductDetailsBloc>()
                                  .add(const ProductDetailsQuantityDecremented()),
                            ),
                            const Spacer(),
                            Text(
                              '${formatPrice(state.unitPrice, forceTwoDecimals: true)} ${state.product.currencyLabel}',
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        ...state.groups.map((g) => OptionGroupSection(group: g)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: ProductDetailsBottomBar(
            totalText:
                '${formatPrice(state.totalPrice, forceTwoDecimals: true)} ${state.product.currencyLabel}',
            quantity: state.quantity,
            onAddToCart: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تمت الإضافة إلى السلة')),
              );
            },
          ),
        );
      },
    );
  }

  double _headerHeightFor(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final suggested = h * 0.34;
    if (suggested < 240) return 240;
    if (suggested > 340) return 340;
    return suggested;
  }
}

