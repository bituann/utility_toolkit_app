import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? from;
  String? to;

  final TextEditingController fromController = TextEditingController();
  final TextEditingController toController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: fromController,
                    decoration: InputDecoration(hintText: 'From'),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: DropdownButtonFormField<String>(
                    items: [
                      DropdownMenuItem(
                        value: 'celcius',
                        child: Text('Celcius'),
                      ),
                      DropdownMenuItem(
                        value: 'fahrenheit',
                        child: Text('Fahrenheit'),
                      ),
                    ],
                    onChanged: (value) => from = value!,
                  ),
                ),
              ],
            ),

            SizedBox(height: 50),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Visibility(
                  visible: to != null,
                  child: Expanded(
                    flex: 2,
                    child: TextField(
                      controller: fromController,
                      decoration: InputDecoration(hintText: 'To'),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: DropdownButtonFormField(
                    items: [
                      DropdownMenuItem(
                        value: 'celcius',
                        child: Text('Celcius'),
                      ),
                      DropdownMenuItem(
                        value: 'fahrenheit',
                        child: Text('Fahrenheit'),
                      ),
                    ],
                    onChanged: (value) => to = value!,
                  ),
                ),
              ],
            ),

            SizedBox(height: 80),

            ElevatedButton(
              onPressed: () {
                if (from == null || to == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        'Please select both "From" and "To" units.',
                      ),
                    ),
                  );
                  return;
                }

                if (fromController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Please enter a value to convert.')),
                  );
                  return;
                }

                final result = convertTemperature(
                  double.parse(fromController.text),
                  from!,
                  to!,
                );

                toController.text = result.toStringAsFixed(2);

                setState(() {});
              },
              child: Text('Convert'),
            ),
          ],
        ),
      ),
    );
  }

  double convertTemperature(double value, String from, String to) {
    if (from == 'celcius' && to == 'fahrenheit') {
      return (value * 9 / 5) + 32;
    } else if (from == 'fahrenheit' && to == 'celcius') {
      return (value - 32) * 5 / 9;
    }
    return value; // No conversion needed
  }
}
