import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_statemangment/provider/multi_provider.dart';
import 'package:provider_statemangment/provider/my_counter_porvider.dart';

class SliderScreen extends StatefulWidget {
  const SliderScreen({super.key});

  @override
  State<SliderScreen> createState() => _SliderScreenState();
}

class _SliderScreenState extends State<SliderScreen> {
  double value = 0.5;
  bool onChanged = false;

  @override
  Widget build(BuildContext context) {
    final multiProvider = Provider.of<MultiProviders>(context, listen: true);
    return Scaffold(
      appBar: AppBar(title: Text("Slider Screen")),
      body: Column(
        children: [
          Consumer<MultiProviders>(
            builder: (context, value, child) {
              return Switch(
                value: value.isOn,
                onChanged: (newvalue) {
                  value.switchValue(newvalue);
                },
              );
            },
          ),
          // using setstate
          // Switch(
          //   value: onChanged,
          //   onChanged: (newChanged) {
          //     onChanged = newChanged;
          //     setState(() {});
          //   },
          // ),
          Consumer<MultiProviders>(
            builder: (context, value, child) => Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.blue.withValues(
                  alpha: multiProvider.isOn ? 0.5 : 1,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          Consumer<MultiProviders>(builder: (context, value, child) => 
             Slider(
              // max: 1,
              // min: 0,
              value: value.slidervalue,
              onChanged: (newvalue) {
                value.sliderValue(newvalue);
                print(value);
               // setState(() {});
              },
            ),
          ),
          Consumer<MultiProviders>(builder: (context, value, child) => 
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.blue.withValues(alpha: value.slidervalue),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
