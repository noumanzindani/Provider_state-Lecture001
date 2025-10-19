import 'package:flutter/material.dart';

class Valuelinser extends StatelessWidget {
  Valuelinser({super.key});
  final ValueNotifier<int> counter = ValueNotifier<int>(0);
  final ValueNotifier<bool> isvisible = ValueNotifier<bool>(false);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Valuelinser Screen')),
      body: Column(
        children: [
          ValueListenableBuilder(
            valueListenable: isvisible,
            builder: (context, value, child) {
              return TextFormField(
                obscuringCharacter: "*",
                obscureText: isvisible.value ? false : true,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Password',
                  
                  suffix: InkWell(
                    onTap: () {
                      isvisible.value = !isvisible.value;
                    },
                    child: Icon(
                      value ? Icons.remove_red_eye : Icons.visibility_off,
                    ),
                  ),
                ),
              );
            },
          ),
          Center(
            child: ValueListenableBuilder(
              valueListenable: counter,
              builder: (context, value, child) {
                return Text(
                  'Counter Value: $value',
                  style: const TextStyle(fontSize: 30),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          counter.value++;
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
