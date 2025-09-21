import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test_store/ui/cart/view_model/cart_bloc.dart';
import 'package:go_router/go_router.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Align(
        alignment: AlignmentGeometry.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            Text('"Payment" service', style: const TextStyle(fontSize: 24)),
            Spacer(),
            FilledButton.icon(
              onPressed: () {
                context.read<CartBloc>().add(CartProductModified(action: CartAction.clear));
                context.go('/store');
              },
              icon: Icon(Icons.check),
              style: ButtonStyle(minimumSize: WidgetStatePropertyAll(Size.square(100))),
              label: Text("Set payment to pass"),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () {
                context.go('/store');
              },
              icon: Icon(Icons.close),
              style: ButtonStyle(minimumSize: WidgetStatePropertyAll(Size.square(100))),
              label: Text("Set payment to fail"),
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
