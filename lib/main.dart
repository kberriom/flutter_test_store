import 'dart:collection';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test_store/data/model/data_model_init.dart';
import 'package:flutter_test_store/data/repository/product_repository.dart';
import 'package:flutter_test_store/data/services/api_client_service.dart';
import 'package:flutter_test_store/domain/domain_mapper_init.dart';
import 'package:flutter_test_store/routing/router.dart';
import 'package:flutter_test_store/ui/cart/view_model/cart_bloc.dart';
import 'package:flutter_test_store/ui/cart/view_model/cart_list_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:google_fonts/google_fonts.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  GetIt.instance.registerSingleton<FlutterSecureStorage>(
    FlutterSecureStorage(aOptions: const AndroidOptions(encryptedSharedPreferences: true)),
  );
  GetIt.instance.registerSingleton<ApiClientService>(ApiClientService());
  GetIt.instance.registerSingleton<ProductRepository>(ProductRepository());
  initDomainMappers();
  initDataMappers();
  runApp(const TestStoreApp());
}

class TestStoreApp extends StatelessWidget {
  const TestStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CartBloc>(lazy: false, create: (context) => CartBloc()..add(CartStarted())),
        BlocProvider(create: (context) => CartListBloc()),
      ],
      child: BlocListener<CartBloc, CartState>(
        listener: (context, state) {
          if (state is CartUpdated) {
            //There needs to be 2 blocs related to cart because cartBloc only keeps ids to keep the API as source truth
            //And when CartBloc is loaded from storage/API the corresponding Product may not exist locally yet.
            context.read<CartListBloc>().add(
              CartListStarted(productsId: LinkedHashSet.of(state.cartSnapshotList.map((e) => e.productId))),
            );
          }
        },
        child: MaterialApp.router(
          title: 'Store',
          debugShowCheckedModeBanner: false,
          routerConfig: AppRouter.router,
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7A9BA8)),
            textTheme: GoogleFonts.notoSansTextTheme(),
          ),
        ),
      ),
    );
  }
}
