import 'package:flutter/material.dart' show GlobalKey, NavigatorState;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test_store/ui/home_product_list/view_model/product_list_bloc.dart';
import 'package:go_router/go_router.dart';

import '../ui/cart/widgets/cart_screen.dart';
import '../ui/checkout/widgets/checkout_screen.dart';
import '../ui/core/ui/persistent_header/widgets/persistent_header.dart';
import '../ui/home_product_list/widgets/home_product_list_screen.dart';
import '../ui/payment/widgets/payment_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _shellNavigatorKey = GlobalKey<NavigatorState>();

final class AppRouter {
  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/store',
    routes: [
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) {
          return PersistentHeader(shellRouter: GoRouter.of(context), child: child);
        },
        routes: [
          GoRoute(
            path: '/store',
            builder: (context, state) {
              return BlocProvider(create: (context) => ProductListBloc()..add(ProductListStarted()), child: const HomeProductListScreen());
            },
            routes: [
              GoRoute(
                path: 'cart',
                builder: (context, state) {
                  return const CartScreen();
                },
              ),
            ],
          ),
          GoRoute(
            path: '/checkout',
            builder: (context, state) {
              return const CheckoutScreen();
            },
            routes: [
              GoRoute(
                path: 'payment',
                builder: (context, state) {
                  return const PaymentScreen();
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
