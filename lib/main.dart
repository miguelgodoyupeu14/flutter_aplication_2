import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_2/src/core/di/service_locator.dart';
import 'package:flutter_application_2/src/presentation/products/pages/product_list_page.dart';
import 'package:flutter_application_2/src/presentation/products/pages/product_form_page.dart';

void main() {
  // Inicializar las dependencias
  ServiceLocator.init();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(
          value: ServiceLocator.productProvider,
        ),
      ],
      child: MaterialApp(
        title: 'Product Manager - Clean Architecture',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF2196F3),
            brightness: Brightness.light,
          ),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            centerTitle: true,
            elevation: 0,
          ),
          cardTheme: CardThemeData(
            elevation: 2,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            filled: true,
            fillColor: Colors.grey[50],
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
            ),
          ),
        ),
        home: const ProductListPage(),
        routes: {
          '/products': (context) => const ProductListPage(),
          '/product-form': (context) => const ProductFormPage(),
        },
      ),
    );
  }
}
