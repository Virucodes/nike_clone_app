import 'package:flutter/material.dart';

class ShopPage extends StatefulWidget{
   const ShopPage({super.key});

   @override
  State<StatefulWidget> createState()=> _ShopPageState();
}

class _ShopPageState extends State<ShopPage>{
    @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return const Center(child: Text('Shop'),);
  }
}