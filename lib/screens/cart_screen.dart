import 'package:flutter/material.dart';
import '../widgets/food_drawer.dart';


class CartScreen extends StatelessWidget {
  final Function(int) onSelect;
  final List<Map<String, dynamic>> cart;
  final VoidCallback onClearCart;
  const CartScreen({Key? key, required this.onSelect, required this.cart, required this.onClearCart}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double total = 0;
    for (var item in cart) {
      total += (item['price'] as double) * (item['qty'] ?? 1);
    }
    return Scaffold(
      appBar: AppBar(title: Text('Carrito')),
      drawer: FoodDrawer(onSelect: onSelect),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: cart.isEmpty
                  ? Center(child: Text('El carrito está vacío'))
                  : ListView.separated(
                      itemCount: cart.length,
                      separatorBuilder: (_, __) => SizedBox(height: 8),
                      itemBuilder: (context, i) => Row(
                        children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: Colors.deepPurple[100],
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Image.network(
                              cart[i]['image'],
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image, size: 28),
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(cart[i]['name'], style: TextStyle(fontWeight: FontWeight.bold)),
                                  Text('Cantidad: ${cart[i]['qty'] ?? 1}'),
                              ],
                            ),
                          ),
                          Text('\$${((cart[i]['price'] as double) * (cart[i]['qty'] ?? 1)).toStringAsFixed(2)}',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text(
                  '\u0024' + (cart.isEmpty ? '0.00' : total.toStringAsFixed(2)),
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onClearCart,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Color(0xFF0066CC),
                      side: BorderSide(color: Color(0xFF0066CC)),
                    ),
                    child: Text('Vaciar carrito'),
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => onSelect(1),
                    child: Text('Comprar'),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF0066CC),
                      foregroundColor: Colors.white,
                    ),
                    child: Text('Pagar'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
