import 'package:flutter/material.dart';

class YSayfasi extends StatefulWidget {
  const YSayfasi({super.key});

  @override
  State<YSayfasi> createState() => _YSayfasiState();
}

class _YSayfasiState extends State<YSayfasi> {
  @override
  Widget build(BuildContext context) {
    onWillPop: () async {
      // Geri tuşuna basıldığında bu kod çalışır.
      Navigator.of(context).popUntil((route) => route.isFirst);
      // Sayfanın normalde pop olmasını engellemek için `false` döndürüyoruz.
      return false;
    };
    return Scaffold(

      appBar: AppBar(title: const Text("Y Sayfası"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back), // Geri ok ikonunu kullandık.
          onPressed: () {
            // Bu tuşa basıldığında doğrudan ana sayfaya dönme kodunu yazdık.
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
        ),),
      body: Center(
        child: Column(
          children: [
            ElevatedButton(onPressed: (){
              Navigator.of(context).popUntil((route)=> route.isFirst);
            }, child: const Text("Anasayfaya dön"))
          ],
        ),
      ),
    );
  }
}
