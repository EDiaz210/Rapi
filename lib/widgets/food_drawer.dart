import 'package:flutter/material.dart';

class FoodDrawer extends StatelessWidget {
  final Function(int) onSelect;
  const FoodDrawer({Key? key, required this.onSelect}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: const Color.fromARGB(255, 0, 102, 204)),
            margin: EdgeInsets.zero,
            padding: EdgeInsets.zero,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'web/icons/Icon-192.png',
                    fit: BoxFit.cover,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.fastfood),
            title: Text('Inicio'),
            onTap: () => onSelect(0),
          ),
          ListTile(
            leading: Icon(Icons.restaurant_menu),
            title: Text('Productos'),
            onTap: () => onSelect(1),
          ),
          ListTile(
            leading: Icon(Icons.shopping_cart),
            title: Text('Carrito'),
            onTap: () => onSelect(2),
          ),
        ],
      ),
    );
  }
}
