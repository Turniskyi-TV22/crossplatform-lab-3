import 'package:flutter/material.dart';
import 'dart:math';

String calcTask1(double Pc, double sigma1, double sigma2, double B) {
  
  double integrateNormal(double mean, double stdDev, double lower, double upper) {
    double step = 0.001;
    double sum = 0.0;
    for (double x = lower; x <= upper; x += step) {
      double pd = (1 / (stdDev * sqrt(2 * pi))) * exp(-pow(x - mean, 2) / (2 * pow(stdDev, 2)));
      sum += pd * step; 
    }
    return sum;
  }
  
  double lowerBound = Pc - (Pc * 0.05); 
  double upperBound = Pc + (Pc * 0.05);

  double rawDelta1 = integrateNormal(Pc, sigma1, lowerBound, upperBound);
  double deltaW1 = (rawDelta1 * 100).round() / 100; 
  double W1 = Pc * 24 * deltaW1;           
  double W2 = Pc * 24 * (1 - deltaW1);     
  double profit1 = W1 * B;                 
  double penalty1 = W2 * B;                
  double total1 = profit1 - penalty1;     

  double rawDelta2 = integrateNormal(Pc, sigma2, lowerBound, upperBound);
  double deltaW2 = (rawDelta2 * 100).round() / 100;
  double W3 = Pc * 24 * deltaW2;           
  double W4 = Pc * 24 * (1 - deltaW2);    
  double profit2 = W3 * B;                 
  double penalty2 = W4 * B;                
  double total2 = profit2 - penalty2;     

  return "ДО ВДОСКОНАЛЕННЯ:\n"
      "Частка енергії без небалансів: ${(deltaW1 * 100).toStringAsFixed(1)}%\n"
      "Прибуток: ${profit1.toStringAsFixed(1)} тис. грн\n"
      "Штраф: ${penalty1.toStringAsFixed(1)} тис. грн\n"
      "Чистий прибуток: ${total1.toStringAsFixed(1)} тис. грн\n\n"
      "ПІСЛЯ ВДОСКОНАЛЕННЯ:\n"
      "Частка енергії без небалансів: ${(deltaW2 * 100).toStringAsFixed(1)}%\n"
      "Прибуток: ${profit2.toStringAsFixed(1)} тис. грн\n"
      "Штраф: ${penalty2.toStringAsFixed(1)} тис. грн\n"
      "Чистий прибуток: ${total2.toStringAsFixed(1)} тис. грн\n";
}


void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Лабораторна робота №3"),
        ),
        body: Task1Page(),
      ),
    );
  }
}


class Task1Page extends StatefulWidget {
  const Task1Page({super.key});

  @override
  State<Task1Page> createState() => _Task1PageState();
}

class _Task1PageState extends State<Task1Page> {
  Map<String, double> inputValues = {};
  List<String> labels = ["P", "σ1", "σ2", "B"];
  String result = "Введіть дані та натисніть Calculate";

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            for (var label in labels)
              InputRow(
                label: label,
                onSubmitGuess: (String value) {
                  inputValues[label] = double.tryParse(value.replaceAll(',', '.')) ?? 0.0;
                },
              ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed:() {
                setState(() {
                  result = calcTask1(
                    inputValues["P"] ?? 0.0,
                    inputValues["σ1"] ?? 0.0,
                    inputValues["σ2"] ?? 0.0,
                    inputValues["B"] ?? 0.0,
                  );
                });
              }, 
              child: Text("Calculate")
            ),
            const SizedBox(height: 20),
            Text(
              result, 
              style: const TextStyle(fontSize: 16),
            ),
            
          ],
        )
      )
    );
  }
}




class InputRow extends StatelessWidget {
  const InputRow({super.key, required this.label, required this.onSubmitGuess});

  final void Function(String) onSubmitGuess;
  final String label;
  //final TextEditingController _textEditingController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 16.0),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            child: Text(
              label,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: TextField(
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              onChanged: onSubmitGuess,
              decoration: const InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(35)),
                ),
              ),
            )
          )
        ],
      ),
    );
  }
}