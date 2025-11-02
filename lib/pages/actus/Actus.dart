import 'package:flutter/material.dart';
import 'package:med/widgets/header.dart';

class ActusPage extends StatelessWidget {
  const ActusPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
        //backgroundColor: Colors.green,
        title: const Text("Accueil"),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
               children: [
                HeaderSection(),
               ],
            )
          ],
        ),
      ),
    );
  }
}