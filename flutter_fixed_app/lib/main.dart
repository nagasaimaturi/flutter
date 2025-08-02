import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/auth_provider.dart';
import 'providers/cart_provider.dart';
import 'providers/product_provider.dart';
import 'utils/app_theme.dart';
import 'utils/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final AuthProvider _authProvider;
  late final CartProvider _cartProvider;
  late final ProductProvider _productProvider;

  @override
  void initState() {
    super.initState();

    // Initialize providers
    _authProvider = AuthProvider();
    _cartProvider = CartProvider();
    _productProvider = ProductProvider();

    // Load user and cart data once after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _authProvider.loadUser();
      _cartProvider.loadCart();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>.value(value: _authProvider),
        ChangeNotifierProvider<CartProvider>.value(value: _cartProvider),
        ChangeNotifierProvider<ProductProvider>.value(value: _productProvider),
      ],
      child: MaterialApp.router(
        title: 'Flutter E-commerce',
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter.createRouter(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
