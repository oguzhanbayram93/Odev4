import 'package:flutter/material.dart';
import 'package:odev4/a_sayfasi.dart';
import 'package:odev4/x_sayfasi.dart';

class Anasayfa extends StatefulWidget {
  const Anasayfa({super.key});

  @override
  State<Anasayfa> createState() => _AnasayfaState();
}

class _AnasayfaState extends State<Anasayfa> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Anasayfa")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(onPressed: (){
              Navigator.push(context,MaterialPageRoute(builder: (context)=> ASayfasi()));
            },
                child: const Text("A Sayfasına Git")),
            ElevatedButton(onPressed: (){
              Navigator.push(context,MaterialPageRoute(builder: (context)=> XSayfasi()));
            },
                child: const Text("X Sayfasına git")),
          ],
        ),
      ),
    );
  }
}
