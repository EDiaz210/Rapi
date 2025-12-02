import 'package:flutter/material.dart';
import '../widgets/food_drawer.dart';
import '../widgets/product_card.dart';

class ProductsScreen extends StatefulWidget {
  final Function(int) onSelect;
  final List<Map<String, dynamic>> products;
  final Function(Map<String, dynamic>) onAddToCart;
  const ProductsScreen({Key? key, required this.onSelect, required this.products, required this.onAddToCart}) : super(key: key);

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  String search = '';
  bool showOnlyPizza = false;
  bool showOnlyOffers = false;
  String selectedType = 'Todos';

  @override
  Widget build(BuildContext context) {
    // Filtrar productos según los controles
    List<Map<String, dynamic>> filtered = widget.products.where((p) {
      if (showOnlyPizza && !(p['isPizza'] ?? false)) return false;
      if (showOnlyOffers && !(p['offer'] ?? false)) return false;
      if (selectedType != 'Todos' && p['type'] != selectedType) return false;
      if (search.isNotEmpty && !(p['name'] as String).toLowerCase().contains(search.toLowerCase())) return false;
      return true;
    }).toList();
    return Scaffold(
      appBar: AppBar(title: Text('Productos')),
      drawer: FoodDrawer(onSelect: widget.onSelect),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Buscar producto',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) => setState(() => search = value),
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: CheckboxListTile(
                    title: Text('Solo pizza'),
                    value: showOnlyPizza,
                    onChanged: (v) => setState(() => showOnlyPizza = v ?? false),
                  ),
                ),
                Expanded(
                  child: SwitchListTile(
                    title: Text('Solo ofertas'),
                    value: showOnlyOffers,
                    onChanged: (v) => setState(() => showOnlyOffers = v),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Text('Tipo: '),
                Radio<String>(
                  value: 'Todos',
                  groupValue: selectedType,
                  onChanged: (v) => setState(() => selectedType = v!),
                ),
                Text('Todos'),
                Radio<String>(
                  value: 'Veg',
                  groupValue: selectedType,
                  onChanged: (v) => setState(() => selectedType = v!),
                ),
                Text('Veg'),
                Radio<String>(
                  value: 'NoVeg',
                  groupValue: selectedType,
                  onChanged: (v) => setState(() => selectedType = v!),
                ),
                Text('No Veg'),
              ],
            ),
            SizedBox(height: 12),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                children: filtered.map((p) => ProductCard(
                  name: p['name'],
                  image: p['image'],
                  price: p['price'],
                  offer: p['offer'] ?? false,
                  onTap: () => widget.onAddToCart(p),
                )).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
