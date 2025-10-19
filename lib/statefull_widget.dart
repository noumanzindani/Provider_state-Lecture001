import 'package:flutter/material.dart';

class StatFulWidget extends StatefulWidget {
  const StatFulWidget({super.key});
  @override
  State<StatFulWidget> createState() => _StatFulWidgetState();
}

class _StatFulWidgetState extends State<StatFulWidget> {
  @override
  Widget build(BuildContext context) {
    print("object");
    var x = DateTime.now();
    setState(() {
      
    });
    return Scaffold(
      appBar: AppBar(title: Text("Stateful Widget")),
      body: Column(children: [Center(child: Text(x.toString()))]),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          x;
          print(x);
          setState(() {});
        },
      ),
    );
  }
}
