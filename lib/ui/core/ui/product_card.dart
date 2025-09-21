import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test_store/domain/product.dart';
import 'package:flutter_test_store/ui/cart/view_model/cart_bloc.dart';

import '../dimentions.dart';
import 'list_helper_widgets.dart';
import 'loading_shimmer.dart';

class ProductListCardWidget extends StatelessWidget {
  final Product product;
  final FixedExtentItemConstraints itemConstraints;

  const ProductListCardWidget({super.key, required this.product, required this.itemConstraints});

  @override
  Widget build(BuildContext context) {
    return Container(
      key: ValueKey<int>(product.hashCode),
      alignment: Alignment.center,
      constraints: BoxConstraints(
        minWidth: itemConstraints.cardMinWidthConstraints,
        maxWidth: itemConstraints.cardMaxWidthConstraints,
        minHeight: itemConstraints.cardHeight,
        maxHeight: itemConstraints.cardHeight,
      ),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kBorderRadiusSmall)),
          backgroundColor: Theme.of(context).colorScheme.surface,
        ),
        onPressed: () {
          //Not in current project scope
        },
        child: Row(
          children: [
            CachedNetworkImage(
              imageUrl: product.imageUrl,
              width: MediaQuery.widthOf(context) / 3.5,
              height: itemConstraints.cardHeight - 16 * 2,
              placeholder: (_, _) => FixedExtentShimmerList(
                itemCount: 1,
                animationController: itemConstraints.animationController,
                itemExtent: itemConstraints.cardHeight,
                itemsPadding: 16,
                itemMinWidth: itemConstraints.cardMinWidthConstraints,
                itemMaxWidth: itemConstraints.cardMaxWidthConstraints,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.title,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      '\$ ${product.price}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                    ),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          FilledButton.icon(
                            onPressed: () {
                              context.read<CartBloc>().add(
                                CartProductModified(action: CartAction.add, productId: product.productId),
                              );
                            },
                            icon: Icon(Icons.add_shopping_cart_outlined),
                            style: ButtonStyle(minimumSize: WidgetStatePropertyAll(Size.square(30))),
                            label: Text("Add to Cart"),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CartProductCard extends StatelessWidget {
  final Product product;
  final int count;
  final FixedExtentItemConstraints itemConstraints;
  final bool showAddRemoveButtons;

  const CartProductCard({
    super.key,
    required this.product,
    required this.count,
    required this.itemConstraints,
    this.showAddRemoveButtons = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      key: ValueKey<int>(product.hashCode),
      alignment: Alignment.center,
      constraints: BoxConstraints(
        minWidth: itemConstraints.cardMinWidthConstraints,
        maxWidth: itemConstraints.cardMaxWidthConstraints,
        minHeight: itemConstraints.cardHeight,
        maxHeight: itemConstraints.cardHeight,
      ),
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kBorderRadiusSmall)),
          backgroundColor: Theme.of(context).colorScheme.surface,
        ),
        onPressed: () {
          //Not in current project scope
        },
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: CachedNetworkImage(
                imageUrl: product.imageUrl,
                width: MediaQuery.widthOf(context) / 3.5,
                height: itemConstraints.cardHeight - 16 * 2,
                placeholder: (_, _) => FixedExtentShimmerList(
                  itemCount: 1,
                  animationController: itemConstraints.animationController,
                  itemExtent: itemConstraints.cardHeight,
                  itemsPadding: 16,
                  itemMinWidth: itemConstraints.cardMinWidthConstraints,
                  itemMaxWidth: itemConstraints.cardMaxWidthConstraints,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (showAddRemoveButtons)
                      Flexible(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            IconButton(
                              onPressed: () {
                                context.read<CartBloc>().add(
                                  CartProductModified(action: CartAction.removeAllOf, productId: product.productId),
                                );
                              },
                              icon: Icon(Icons.close, size: 30),
                            ),
                          ],
                        ),
                      ),
                    if (!showAddRemoveButtons) const SizedBox.square(dimension: 30),
                    Text(
                      product.title,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      '\$ ${product.price}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                    ),
                    Text("Item count: $count"),
                    //Any price related operations should be done server side in a real system due to things like rounding
                    Text("Subtotal: \$ ${(product.numPrice * count).toStringAsFixed(2)}"),
                    const SizedBox(height: 16),
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          if (showAddRemoveButtons)
                            Column(
                              children: [
                                FilledButton.icon(
                                  onPressed: () {
                                    context.read<CartBloc>().add(
                                      CartProductModified(action: CartAction.add, productId: product.productId),
                                    );
                                  },
                                  icon: Icon(Icons.add),
                                  style: ButtonStyle(minimumSize: WidgetStatePropertyAll(Size(20, 30))),
                                  label: Text("Add"),
                                ),
                                FilledButton.icon(
                                  onPressed: () {
                                    context.read<CartBloc>().add(
                                      CartProductModified(action: CartAction.remove, productId: product.productId),
                                    );
                                  },
                                  icon: Icon(Icons.remove),
                                  style: ButtonStyle(minimumSize: WidgetStatePropertyAll(Size(20, 30))),
                                  label: Text("Remove"),
                                ),
                              ],
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
