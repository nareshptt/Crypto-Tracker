import 'package:flutter/material.dart';

class CoinCard extends StatelessWidget {
  final Map coin;
  final VoidCallback onTap;
  const CoinCard({required this.coin, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isPositive = (coin['price_change_percentage_24h'] ?? 0) > 0;

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      margin: EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        contentPadding: EdgeInsets.all(12),
        leading: Image.network(coin['image'], width: 40),
        title: Text(
          coin['name'],
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          "\$${coin['current_price']}",
          style: TextStyle(color: isPositive ? Colors.green : Colors.redAccent),
        ),
        trailing: Container(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: isPositive
                ? Colors.green.withOpacity(0.15)
                : Colors.red.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            "${coin['price_change_percentage_24h']?.toStringAsFixed(2)}%",
            style: TextStyle(
              color: isPositive ? Colors.green : Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
