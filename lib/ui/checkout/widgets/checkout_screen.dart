import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:simple_animations/animation_mixin/animation_mixin.dart';

import '../../cart/view_model/cart_bloc.dart';
import '../../cart/view_model/cart_list_bloc.dart';
import '../../core/ui/adaptive_list_builder.dart';
import '../../core/ui/list_helper_widgets.dart';
import '../../core/ui/product_card.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> with AnimationMixin {
  late final FixedExtentItemConstraints fixedExtentItemConstraints;

  @override
  void initState() {
    fixedExtentItemConstraints = FixedExtentItemConstraints(
      animationController: createController(unbounded: true, fps: 60),
      cardHeight: 300,
      cardMinWidthConstraints: 300,
      cardMaxWidthConstraints: 800,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: BlocBuilder<CartBloc, CartState>(
          builder: (context, cartState) {
            switch (cartState) {
              case CartInitial():
              case CartLoadInProgress():
                return CustomScrollView(
                  physics: NeverScrollableScrollPhysics(),
                  slivers: [GenericSliverLoadingShimmer(fixedExtentItemConstraints: fixedExtentItemConstraints)],
                );
              case CartUpdated():
                return BlocBuilder<CartListBloc, CartListState>(
                  builder: (context, state) {
                    switch (state) {
                      case CartListInitial():
                      case CartListLoadInProgress():
                        return CustomScrollView(
                          physics: NeverScrollableScrollPhysics(),
                          slivers: [GenericSliverLoadingShimmer(fixedExtentItemConstraints: fixedExtentItemConstraints)],
                        );
                      case CartListFailure():
                        return CustomScrollView(
                          physics: NeverScrollableScrollPhysics(),
                          slivers: [GenericSliverWarning(errorMessage: state.error)],
                        );
                      case CartListSuccess():
                        if (state.productList.isEmpty) {
                          return CustomScrollView(
                            physics: NeverScrollableScrollPhysics(),
                            slivers: [GenericSliverWarning(errorMessage: "Cart is empty")],
                          );
                        }
                        return CustomScrollView(
                          physics: AlwaysScrollableScrollPhysics(),
                          slivers: [
                            if (state.productList.isNotEmpty)
                              Builder(
                                builder: (context) {
                                  //This sum should be done server side on real systems
                                  double total = state.productList
                                      .map(
                                        (e) =>
                                            e.numPrice *
                                            cartState.cartSnapshotList
                                                .firstWhere((element) => element.productId == e.productId)
                                                .count,
                                      )
                                      .reduce((value, element) => value + element);
                                  return CartFinalSummaryWidget(total: total);
                                },
                              ),
                            AdaptiveSliverListBuilder(
                              list: state.productList,
                              itemWidget: (data, itemConstraints) {
                                return CartProductCard(
                                  product: data,
                                  count: cartState.cartSnapshotList
                                      .firstWhere((element) => element.productId == data.productId)
                                      .count,
                                  itemConstraints: fixedExtentItemConstraints,
                                  showAddRemoveButtons: false,
                                );
                              },
                              itemConstraints: fixedExtentItemConstraints,
                            ),
                          ],
                        );
                    }
                  },
                );
              case CartUpdateFailure():
                return CustomScrollView(
                  physics: NeverScrollableScrollPhysics(),
                  slivers: [GenericSliverWarning(errorMessage: cartState.errorMessage)],
                );
            }
          },
        ),
      ),
    );
  }
}

class CartFinalSummaryWidget extends StatelessWidget {
  final double total;

  const CartFinalSummaryWidget({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return PinnedHeaderSliver(
      child: Container(
        constraints: BoxConstraints(minHeight: 40),
        color: Theme.of(context).scaffoldBackgroundColor,
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Grand total",
                      style: const TextStyle(fontSize: 32, fontStyle: FontStyle.italic, fontWeight: FontWeight.w900),
                    ),
                    Text("\$ ${total.toStringAsFixed(2)}", style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Column(
                children: [
                  FilledButton.tonal(
                    onPressed: () {
                      context.push('/checkout/payment');
                    },
                    child: Text("Pay", style: const TextStyle(fontWeight: FontWeight.bold)),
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
