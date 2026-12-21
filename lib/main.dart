import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const MenuPage());
  }
}

// หน้าเมนู (เริ่มต้นที่หน้านี้)
class MenuPage extends StatelessWidget {
  const MenuPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เมนู')),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Calculate1Page()),
              );
            },
            child: Text("คำนวณพื้นที่สี่เหลี่ยม"),
          ),
        ],
      ),
    );
  }
}

// หน้าคํานวณ 1
class Calculate1Page extends StatefulWidget {
  const Calculate1Page({super.key});
  @override
  State<Calculate1Page> createState() => _Calculate1PageState();
}

class _Calculate1PageState extends State<Calculate1Page> {
  // พื้นทีี่ = กว้าง * ขาว
  // output = input1 * input2
  //====== ประกาศตัวแปร, คำนวณ =====
  final widthController = TextEditingController();
  final lengthController = TextEditingController();

  double area = 0;
  double w = 0;
  double l = 0;

  void calculate(){
    w = double.tryParse(widthController.text) ?? 0;
    l = double.tryParse(lengthController.text) ?? 0;

    setState(() {
      area = w * l;
    });
  }
  //====== สร้างหน้าจอ ======
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('คํานวณพื้นที่สี่เหลี่ยม')),
      body: Column(
        children: [
          Text("กว้าง ${w} เมตร ยาว ${l} เมตร"),
          Text("พื้นที่สี่เหลี่ยม เท่ากับ ${area} ตารางเมตร"),
          TextField(
            controller: widthController,
            decoration: InputDecoration(
              label: Text("กว้าง (เมตร)"),
              icon: Icon(Icons.looks_one),
              iconColor: Colors.pink
            ),
          ),
          TextField(
              controller: lengthController,
            decoration: InputDecoration(
                label: Text("ยาว (เมตร)"),
                icon: Icon(Icons.looks_two),
                iconColor: Colors.red
            ),
          ),
          ElevatedButton(
              onPressed: calculate,
              child: Text("คำนวณ"))
        ],
      )
    );
  }
}
