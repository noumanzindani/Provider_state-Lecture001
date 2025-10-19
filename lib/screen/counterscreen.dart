import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_statemangment/provider/my_counter_porvider.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = Provider.of<MyCounterPorvider>(context, listen: true);
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => counter.incrementCounter(),
        child: Icon(Icons.add),
      ),
      appBar: AppBar(title: Text("Counter Screen")),
      body: Column(
        children: [
          Center(
            child: Consumer<MyCounterPorvider>(
              builder: (context, value, child) {
                return Text(value.count.toString());
              },
            ),
          ),
        ],
      ),
    );
  }
}
