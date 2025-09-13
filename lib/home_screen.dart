
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _numOneTEConroller = TextEditingController();
  final TextEditingController _numTwoTEConroller = TextEditingController();
  double _result = 0.0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Calculator',
          style: TextStyle(
            fontSize: 18,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _numOneTEConroller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'number 1',
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _numTwoTEConroller,
              // key: TextInputType.number,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'number 2',
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    _add();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    iconColor: Colors.red,
                  ),
                  icon: Icon(Icons.add),
                  label: Text('Add'),
                ),
                const SizedBox(width: 10), // বাটনের মাঝে ফাঁকা
                ElevatedButton.icon(
                  onPressed: () {
                    _sub();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    iconColor: Colors.red,
                  ),
                  icon: Icon(Icons.remove),
                  label: Text(
                    'Sub',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    _Multiply();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                    iconColor: Colors.red,
                  ),
                  icon: Icon(Icons.star_border),
                  label: Text(
                    'Multiply',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                const SizedBox(width: 10), // বাটনের মাঝে ফাঁকা
                ElevatedButton.icon(
                  onPressed: () {
                    _Division();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xff523e3c),
                    foregroundColor: Colors.white,
                    iconColor: Colors.red,
                  ),
                  icon: Icon(Icons.ac_unit_outlined),
                  label: Text(
                    'Division',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Text(
              'Result : $_result',
              style: TextStyle(fontSize: 24),
            ),
          ],
        ),
      ),
    );
  }

  void _add() {
    double numberOne = double.tryParse(_numOneTEConroller.text) ?? 0;
    double numberTwo = double.tryParse(_numTwoTEConroller.text) ?? 0;
    _result = numberOne + numberTwo;
    setState(() {});
  }

  void _sub() {
    double numberOne = double.tryParse(_numOneTEConroller.text) ?? 0;
    double numberTwo = double.tryParse(_numTwoTEConroller.text) ?? 0;
    _result = numberOne - numberTwo;
    setState(() {});
  }

  void _Multiply() {
    double numberOne = double.tryParse(_numOneTEConroller.text) ?? 0;
    double numberTwo = double.tryParse(_numTwoTEConroller.text) ?? 0;
    _result = numberOne * numberTwo;
    setState(() {});
  }

  void _Division() {
    double numberOne = double.tryParse(_numOneTEConroller.text) ?? 0;
    double numberTwo = double.tryParse(_numTwoTEConroller.text) ?? 0;
    _result = numberOne / numberTwo;
    setState(() {});
  }

  @override
  void dispose() {
    _numOneTEConroller.dispose();
    _numTwoTEConroller.dispose();
    super.dispose();
  }
}
