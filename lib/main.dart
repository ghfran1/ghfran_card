
import 'dart:ffi';

import 'package:flutter/material.dart';
import 'dart:math';
void main(){
  runApp(MaterialApp(
    home: Scaffold(
      backgroundColor: Colors.indigo,
      appBar: AppBar(
        title: Text('تطابق الصوره'),
         backgroundColor: Colors.indigo[800],
        ),
        body:Imagepage() ,
        ),
  ));
}

class Imagepage extends StatefulWidget {
  const Imagepage({super.key});

  @override
  State<Imagepage> createState() => _ImagepageState();
}

class _ImagepageState extends State<Imagepage> 
  {
     
  int  leftImageNumber =1;
  int  RightImageNumber =2;
  void ghfran() {
      leftImageNumber = Random().nextInt(5)+1;
       RightImageNumber = Random().nextInt(5)+1;
  }
 

  @override
  Widget build(BuildContext context) {


 
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Text
        (
          leftImageNumber == RightImageNumber ? 
          'لقد نجحت':
          'حاول مره اخرى',
        style: TextStyle(
          fontSize: 42.0,
          color: Colors.white,
        ),
        
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              Expanded(
                
                child:  TextButton(
                      onPressed: () {
                        setState(() {
                          
                          ghfran();
                        });
                        
                  
                  },
                  child: Image(
                  image: AssetImage('images/image-$leftImageNumber.png'),
                  ),
                ),
          
                ),
          
                 Expanded(
          
          
          
                  child:  TextButton(
                      onPressed: () {
                         setState(() {
                          
                          ghfran();
                        });
                      
                  },
          
                  
                  child:  Image(
                  
                   image: AssetImage('images/image-$RightImageNumber.png'),
                                ),
          
                ),
                      ),
            ],
          ),
        ),
      ],
    );
  }
  
}







