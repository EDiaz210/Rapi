import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/products_screen.dart';
import 'screens/product_detail_screen.dart';
import 'screens/cart_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rappi Demo',
      theme: ThemeData(
        colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: Color(0xFF0066CC),
          onPrimary: Colors.white,
          secondary: Colors.black,
          onSecondary: Colors.white,
          error: Colors.red,
          onError: Colors.white,
          background: Colors.white,
          onBackground: Colors.black,
          surface: Colors.white,
          onSurface: Colors.black,
        ),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF0066CC),
          foregroundColor: Colors.white,
          iconTheme: IconThemeData(color: Colors.white),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF0066CC),
            foregroundColor: Colors.white,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: Color(0xFF0066CC),
            side: BorderSide(color: Color(0xFF0066CC)),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: Color(0xFF0066CC),
          ),
        ),
        useMaterial3: true,
      ),
      home: const MainNavigator(),
    );
  }
}

class MainNavigator extends StatefulWidget {
  const MainNavigator({Key? key}) : super(key: key);

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  int _selectedIndex = 0;

  void _clearCart() {
    setState(() {
      _cart.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Carrito vaciado')),
    );
  }

  // Datos quemados de productos
  final List<Map<String, dynamic>> _products = [
    {
      'name': 'Pizza Margarita',
      'image': 'https://assets.tmecosys.com/image/upload/t_web_rdp_recipe_584x480/img/recipe/ras/Assets/5802fab5-fdce-468a-a830-43e8001f5a72/Derivates/c00dc34a-e73d-42f0-a86e-e2fd967d33fe.jpg',
      'price': 12.0,
      'type': 'Veg',
      'isPizza': true,
      'offer': true,
    },
    {
      'name': 'Hamburguesa Clásica',
      'image': 'https://s7d1.scene7.com/is/image/mcdonalds/DC_202302_0005-999_BigMac_1564x1564-1?wid=1000&hei=1000&dpr=off',
      'price': 10.0,
      'type': 'NoVeg',
      'isPizza': false,
      'offer': false,
    },
    {
      'name': 'Pizza Pepperoni',
      'image': 'https://cdn7.kiwilimon.com/recetaimagen/13534/640x426/6024.jpg.webp',
      'price': 14.0,
      'type': 'NoVeg',
      'isPizza': true,
      'offer': false,
    },
    {
      'name': 'Helado',
      'image': 'https://estag.fimagenes.com/img/2/1/S/V/K/1SVK_900.jpg',
      'price': 5.0,
      'type': 'Veg',
      'isPizza': false,
      'offer': true,
    },
    {
      'name': 'Ensalada',
      'image': 'https://comidasperuanas.net/wp-content/uploads/2023/07/Receta-de-Ensalada-Kfc.webp',
      'price': 8.0,
      'type': 'Veg',
      'isPizza': false,
      'offer': false,
    },
    {
      'name': 'Pollo Frito',
      'image': 'https://www.hazteveg.com/img/recipes/full/202102/R12-17257.jpg',
      'price': 11.0,
      'type': 'NoVeg',
      'isPizza': false,
      'offer': true,
    },
  ];

  final List<Map<String, dynamic>> _cart = [];

  void _onDrawerSelect(int index) {
    setState(() {
      _selectedIndex = index;
    });
    // Solo cerrar el Drawer si está abierto
    if (Scaffold.maybeOf(context)?.isDrawerOpen ?? false) {
      Navigator.of(context).pop();
    }
  }

  void _addToCart(Map<String, dynamic> product) {
    setState(() {
      final idx = _cart.indexWhere((p) => p['name'] == product['name']);
      if (idx >= 0) {
        _cart[idx]['qty'] = (_cart[idx]['qty'] ?? 1) + 1;
      } else {
        _cart.add({...product, 'qty': 1});
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product['name']} agregado al carrito')),
    );
  }

  @override
  Widget build(BuildContext context) {
    Widget body;
    switch (_selectedIndex) {
      case 0:
        body = HomeScreen(onSelect: _onDrawerSelect);
        break;
      case 1:
        body = ProductsScreen(
          onSelect: _onDrawerSelect,
          products: _products,
          onAddToCart: _addToCart,
        );
        break;
      case 2:
        body = CartScreen(
          onSelect: _onDrawerSelect,
          cart: _cart,
          onClearCart: _clearCart,
        );
        break;
      default:
        body = HomeScreen(onSelect: _onDrawerSelect);
    }
    return body;
  }
}
