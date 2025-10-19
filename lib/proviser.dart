import 'dart:async';

import 'package:flutter/material.dart';

class Provider extends StatefulWidget {
  const Provider({super.key});

  @override
  State<Provider> createState() => _ProviderState();
}

class _ProviderState extends State<Provider> {
  int count = 0;
  @override
  void initState() {
    super.initState();
    Timer.periodic(Duration(seconds: 1), (timer) {
      count++;
      print(count);
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    print("object" + count.toString());
    return Scaffold(
      appBar: AppBar(title: Text("PROVIDER")),
      body: Column(
        children: [
          Center(
            child: Text(
              DateTime.now().hour.toString() +
                  ":" +
                  DateTime.now().minute.toString() +
                  ":" +
                  DateTime.now().second.toString() +
                  ":",
            ),
          ),
          Center(child: Text(count.toString())),
        ],
      ),
    );
  }
}
