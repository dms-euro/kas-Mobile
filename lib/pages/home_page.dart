import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List dataKas = [];

  Future getKas() async {
    final prefs = await SharedPreferences.getInstance();
    String? token = prefs.getString('token');

    final response = await http.get(
      Uri.parse('http://10.0.2.2:8000/api/kas'),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json'
      },
    );

    final data = jsonDecode(response.body);
    setState(() {
      dataKas = data['data']['data']; // pagination
    });
  }

  @override
  void initState() {
    super.initState();
    getKas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Data Kas')),
      body: ListView.builder(
        itemCount: dataKas.length,
        itemBuilder: (context, index) {
          final item = dataKas[index];
          return ListTile(
            title: Text(item['nama']),
            subtitle: Text(item['tanggal']),
            trailing: Text(item['status_bayar']),
          );
        },
      ),
    );
  }
}