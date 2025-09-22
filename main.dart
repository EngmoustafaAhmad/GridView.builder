import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}




class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List mobiles=[
    {
      "name":"s20 Ultra",
      "screen":"6.2",
      "cpu":"8 core"
    },
    {
      "name":"s21 Ultra",
      "screen":"6.5",
      "cpu":"10 core"
    },
    {
      "name":"s22 Ultra",
      "screen":"6.8",
      "cpu":"12 core"
    },
  ];
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(title: const Text("Dialog Test")),
      body: GridView.builder(
        scrollDirection: Axis.vertical,//default
        itemCount: mobiles.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 5,
          mainAxisSpacing: 5
          ), 
          itemBuilder: (context, index) {
        return ListTile(
          tileColor: Colors.blue,
          title: Text("${mobiles[index]['name']}"),
          subtitle: Text("${mobiles[index]['screen']}"),
          trailing: Text("${mobiles[index]['cpu']}"),
        );
      
      },)
    );
  }
}