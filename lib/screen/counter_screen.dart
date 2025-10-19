import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_statemangment/provider/counter_provider.dart';

class CounterScreens extends StatelessWidget {
  const CounterScreens({super.key});

  @override
  Widget build(BuildContext context) {
    final counter = Provider.of<CounterProvider>(context, listen: true);
    print("Complete Screen Build");
    return Scaffold(
      appBar: AppBar(title: Text("Provider")),
      body: Column(
        children: [
          Consumer<CounterProvider>(
            builder: (context, value, child) {
              print("Only This Widget Builds");

              return Text(value.count.toString());
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter.decrementCounter();
        },
      ),
    );
  }
}
