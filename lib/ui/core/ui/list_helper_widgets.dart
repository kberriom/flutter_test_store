import 'package:flutter/material.dart';

import '../dimentions.dart';
import 'loading_shimmer.dart';

final class FixedExtentItemConstraints {
  final double cardHeight;
  final double cardMinWidthConstraints;
  final double cardMaxWidthConstraints;

  ///Synchronises all animations to a single [AnimationController]
  ///Useful for syncing shimmer animations on a [SliverFixedExtentList]
  final AnimationController animationController;

  const FixedExtentItemConstraints({
    required this.cardHeight,
    required this.cardMinWidthConstraints,
    required this.cardMaxWidthConstraints,
    required this.animationController,
  });
}

class GenericSliverLoadingShimmer extends StatelessWidget {
  const GenericSliverLoadingShimmer({super.key, required this.fixedExtentItemConstraints});

  final FixedExtentItemConstraints fixedExtentItemConstraints;

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      child: Padding(
        padding: const EdgeInsets.only(left: kBodyHorizontalPadding, right: kBodyHorizontalPadding, top: 10),
        child: FixedExtentShimmerList(
          animationController: fixedExtentItemConstraints.animationController,
          itemExtent: fixedExtentItemConstraints.cardHeight,
          itemsPadding: 16,
          itemMinWidth: fixedExtentItemConstraints.cardMinWidthConstraints,
          itemMaxWidth: fixedExtentItemConstraints.cardMaxWidthConstraints,
        ),
      ),
    );
  }
}

class GenericSliverWarning extends StatelessWidget {
  final IconData icon;
  final String errorMessage;
  final Widget? bottomWidget;

  const GenericSliverWarning({super.key, required this.errorMessage, this.icon = Icons.error, this.bottomWidget});

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Icon(icon, size: 80, color: Theme.of(context).colorScheme.onSurfaceVariant),
          ),
          Text(errorMessage),
          if (bottomWidget != null) bottomWidget!,
        ],
      ),
    );
  }
}
