import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test_store/ui/core/ui/product_card.dart';
import 'package:flutter_test_store/ui/home_product_list/view_model/product_list_bloc.dart';
import 'package:simple_animations/animation_mixin/animation_mixin.dart';

import '../../core/ui/adaptive_list_builder.dart';
import '../../core/ui/list_helper_widgets.dart';

class HomeProductListScreen extends StatefulWidget {
  const HomeProductListScreen({super.key});

  @override
  State<HomeProductListScreen> createState() => _HomeProductListScreenState();
}

class _HomeProductListScreenState extends State<HomeProductListScreen> with AnimationMixin {
  late final FixedExtentItemConstraints fixedExtentItemConstraints;

  @override
  void initState() {
    fixedExtentItemConstraints = FixedExtentItemConstraints(
      animationController: createController(unbounded: true, fps: 60),
      cardHeight: 200,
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
        child: BlocBuilder<ProductListBloc, ProductListState>(
          builder: (context, state) {
            switch (state) {
              case ProductListInitial():
              case ProductListLoadInProgress():
                return CustomScrollView(
                  physics: NeverScrollableScrollPhysics(),
                  slivers: [GenericSliverLoadingShimmer(fixedExtentItemConstraints: fixedExtentItemConstraints)],
                );
              case ProductListFailure():
                return CustomScrollView(
                  physics: NeverScrollableScrollPhysics(),
                  slivers: [GenericSliverWarning(errorMessage: state.error)],
                );
              case ProductListSuccess():
                return CustomScrollView(
                  physics: AlwaysScrollableScrollPhysics(),
                  slivers: [
                    AdaptiveSliverListBuilder(
                      list: state.productList,
                      itemWidget: (data, itemConstraints) {
                        return ProductListCardWidget(product: data, itemConstraints: fixedExtentItemConstraints);
                      },
                      itemConstraints: fixedExtentItemConstraints,
                    ),
                  ],
                );
            }
          },
        ),
      ),
    );
  }
}
