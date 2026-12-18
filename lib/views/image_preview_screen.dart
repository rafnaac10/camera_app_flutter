import 'package:flutter/material.dart';
import 'dart:io';
import 'package:gal/gal.dart';

class ImagePreviewScreen  extends StatelessWidget {

  final String imagePath;
  const ImagePreviewScreen({
    super.key,
    required this.imagePath,
    });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Camera App'),
      ),
      body:SafeArea(
        child: Column(
          children: [
            //  SizedBox(height: 10),

             Padding(
              padding: const EdgeInsets.all(20),
              child:Image.file(
                File(imagePath),
                height:450,
                width:double.infinity,
                fit:BoxFit.contain,
              )
             ),
            

            SizedBox(height: 20),
            Text(
              'Captured image',
              style:TextStyle(
                fontSize: 18,
                fontWeight:FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 20,
              ),
              child: Row(
                children: [
                  Spacer(),
                      
                  ElevatedButton(
                    onPressed: (){
                      Navigator.pop(context);
                    },
                     child:Row(
                      children: [
                        Icon(Icons.replay),
                        Text('Retake'),
                      ],
                     ),
                     ),
                      
                    Spacer(),
                      
                    ElevatedButton(
                      onPressed: () async {
                         await Gal.putImage(imagePath);
                        
                          if (!context.mounted) return;
                        
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Image saved to gallery!'),
                            ),
                          );
                      },
                     child:Row(
                      children: [
                        Icon(Icons.download),
                        Text('Save'),
                      ],
                     ), 
                     ),
                      
                     Spacer(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}