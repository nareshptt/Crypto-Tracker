import 'package:flutter/material.dart';

import '../chart_widget.dart';

class CoinDetailScreen extends StatelessWidget {
  final Map coin;
  const CoinDetailScreen({required this.coin});

  @override
  Widget build(BuildContext context) {
    final bool isPositive = (coin['price_change_percentage_24h'] ?? 0) > 0;
    final sparkline = coin['sparkline_in_7d']?['price'];

    return Scaffold(
      appBar: AppBar(title: Text(coin['name'])),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              margin: EdgeInsets.symmetric(vertical: 10),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Image.network(coin['image'], width: 80),
                    SizedBox(height: 12),
                    Text(
                      coin['name'],
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "(${coin['symbol']?.toUpperCase()})",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              margin: EdgeInsets.symmetric(vertical: 10),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Price: \$${coin['current_price']}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text("Market Cap: \$${coin['market_cap']}"),
                    Text(
                      "24h Change: ${coin['price_change_percentage_24h']?.toStringAsFixed(2)}%",
                      style: TextStyle(
                        color: isPositive ? Colors.green : Colors.redAccent,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (sparkline != null && sparkline.isNotEmpty)
              ChartWidget(sparkline: sparkline, isPositive: isPositive),
          ],
        ),
      ),
    );
  }
}
