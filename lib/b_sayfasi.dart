import 'package:flutter/material.dart';
import 'package:odev4/y_sayfasi.dart';

class BSayfasi extends StatefulWidget {
  const BSayfasi({super.key});

  @override
  State<BSayfasi> createState() => _B_sayfasiState();
}

class _B_sayfasiState extends State<BSayfasi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("B Sayfası")),
      body: Center(
        child: Column(
          mainAxisAlignment:MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(onPressed: (){
              Navigator.push(context,MaterialPageRoute(builder: (context)=> YSayfasi()));
            }, child: const Text("Y Sayfasına git"))
          ],
        ),
      ),
    );
  }
}
