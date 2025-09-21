import 'package:flutter/material.dart';

import 'list_helper_widgets.dart';

class AdaptiveSliverListBuilder<T> extends StatelessWidget {
  final List<T> list;
  final int _childCount;
  final Widget Function(T data, FixedExtentItemConstraints itemConstraints) itemWidget;
  final FixedExtentItemConstraints itemConstraints;
  final double itemPadding;
  final double layoutDoubleBreakpoint;
  final int maxCrossAxisCount;

  ///If null shows a empty box of [itemConstraints.cardHeight]
  final Widget? noMoreItemsWidget;

  const AdaptiveSliverListBuilder({
    super.key,
    required this.list,
    required this.itemWidget,
    required this.itemConstraints,
    this.itemPadding = 16,
    this.layoutDoubleBreakpoint = 950,
    this.maxCrossAxisCount = 2,
    this.noMoreItemsWidget,
  }) : _childCount = noMoreItemsWidget != null ? list.length + 1 : list.length;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.only(top: 10),
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) {
          late final int crossAxisCountPossible;
          if (list.length > 1) {
            if (constraints.crossAxisExtent >= layoutDoubleBreakpoint) {
              crossAxisCountPossible = maxCrossAxisCount >= 2 ? 2 : 1;
            } else {
              crossAxisCountPossible = 1;
            }
          } else {
            crossAxisCountPossible = 1;
          }
          return SliverGrid.builder(
            itemCount: _childCount,
            findChildIndexCallback: (key) {
              final idKey = (key as ValueKey<int>).value;
              final index = list.indexWhere((element) {
                if (element == null) {
                  return false;
                }
                return element.hashCode == idKey;
              });
              return index == -1 ? null : index;
            },
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisSpacing: 16,
              crossAxisCount: crossAxisCountPossible,
              mainAxisExtent: itemConstraints.cardHeight + itemPadding,
            ),
            itemBuilder: (BuildContext context, int index) {
              if (index == list.length) {
                return noMoreItemsWidget ?? const SizedBox.expand();
              }
              return Padding(
                padding: EdgeInsetsGeometry.only(bottom: itemPadding),
                child: itemWidget.call(list[index], itemConstraints),
              );
            },
          );
        },
      ),
    );
  }
}
