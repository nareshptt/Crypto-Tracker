import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '/coin_card.dart';
import 'coin_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List _coins = [];
  bool _isLoading = false;

  Future<void> _fetchCoins() async {
    setState(() {
      _isLoading = true;
    });

    final url =
        "https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd&order=market_cap_desc&per_page=10&page=1&sparkline=true";
    final response = await http.get(Uri.parse(url));

    setState(() {
      _coins = response.statusCode == 200 ? json.decode(response.body) : [];
      _isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    _fetchCoins();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Crypto Tracker",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: _isLoading
            ? Center(child: CircularProgressIndicator())
            : _coins.isEmpty
            ? Center(child: Text("No coins found"))
            : ListView.builder(
                itemCount: _coins.length,
                itemBuilder: (context, idx) {
                  final coin = _coins[idx];
                  return CoinCard(
                    coin: coin,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CoinDetailScreen(coin: coin),
                        ),
                      );
                    },
                  );
                },
              ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _fetchCoins,
        backgroundColor: Colors.blueAccent,
        label: _isLoading ? Text("Loading...") : Text("Refresh"),
        icon: _isLoading
            ? SizedBox(
                height: 16,
                width: 16,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Colors.white,
                ),
              )
            : Icon(Icons.refresh),
      ),
    );
  }
}
