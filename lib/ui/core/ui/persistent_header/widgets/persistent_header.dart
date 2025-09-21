import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test_store/ui/cart/view_model/cart_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class PersistentHeader extends StatelessWidget {
  final Widget child;
  final GoRouter shellRouter;

  const PersistentHeader({super.key, required this.child, required this.shellRouter});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: shellRouter.routerDelegate.state.uri.toString().contains('/', 1)
            ? BackButton(onPressed: () => shellRouter.pop())
            : shellRouter.routerDelegate.state.uri.toString() == '/checkout'
            ? CloseButton(onPressed: () => shellRouter.pushReplacement('/store'))
            : null,
        centerTitle: true,
        title: Text('TestStore', style: GoogleFonts.archivoBlack(textStyle: Theme.of(context).textTheme.headlineMedium)),
        actions: [
          if (shellRouter.routerDelegate.state.uri.toString() == '/store')
            IconButton(
              onPressed: () {
                shellRouter.push('/store/cart');
              },
              icon: BlocBuilder<CartBloc, CartState>(
                builder: (context, state) {
                  switch (state) {
                    case CartInitial():
                    case CartLoadInProgress():
                    case CartUpdateFailure():
                      return SizedBox();
                    case CartUpdated():
                      int count = 0;
                      for (var entry in state.cartSnapshotList) {
                        count += entry.count;
                      }
                      return CartCountIconWidget(key: UniqueKey(), cartCount: count);
                  }
                },
              ),
            ),
          if (shellRouter.routerDelegate.state.uri.toString() == '/store/cart')
            IconButton(
              onPressed: () => context.read<CartBloc>().add(CartProductModified(action: CartAction.clear)),
              icon: Icon(Icons.delete_outline_rounded),
            ),
        ],
      ),
      body: PopScope(canPop: false, child: child),
    );
  }
}

class CartCountIconWidget extends StatelessWidget {
  final int? cartCount;

  const CartCountIconWidget({super.key, this.cartCount});

  @override
  Widget build(BuildContext context) {
    if (cartCount == null || (cartCount != null && cartCount == 0)) {
      return const Icon(Icons.shopping_cart_rounded);
    } else {
      return Stack(
        clipBehavior: Clip.none,
        children: [
          const Icon(Icons.shopping_cart_rounded),
          Positioned(
            left: cartCount! > 99 ? 6 : 12,
            bottom: 12,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(color: Colors.deepOrangeAccent, shape: BoxShape.circle),
              constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
              child: Text(
                '${cartCount! > 99 ? "99+" : cartCount}',
                style: const TextStyle(color: Colors.white, fontSize: 10),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      );
    }
  }
}
