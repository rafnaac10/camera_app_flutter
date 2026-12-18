import 'package:camera/camera.dart';
import 'package:camera_app/main.dart';
import 'package:camera_app/views/image_preview_screen.dart';
import 'package:flutter/material.dart';


class CameraScreen extends StatefulWidget {
  const CameraScreen({super.key});

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {

  late CameraController controller;
  bool isFlashOn = false;
  

  Future<void> initializeCamera() async {
  await controller.initialize();

  setState(() {});
 }

  @override
  void initState(){
    super.initState();

    controller = CameraController(
     cameras[0],
     ResolutionPreset.high,
    );

    initializeCamera(); 
  }

  Future<void> toggleFlash() async {
  isFlashOn = !isFlashOn;

  await controller.setFlashMode(
    isFlashOn ? FlashMode.torch : FlashMode.off,
  );

  setState(() {});
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Camera App'),
        leading:Icon(Icons.camera),
      ),
      body:Column(
        children: [
          Expanded(
            child:CameraPreview(controller),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                children:[
              
                  Spacer(),
              
                  IconButton(
                    onPressed: () async{
                     await toggleFlash();
                    }, 
                    icon:Icon(
                      isFlashOn ? Icons.flash_on :
                      Icons.flash_off,
                      ),
                    ),
              
                    Spacer(),
              
                    GestureDetector(
                      onTap: ()async{
                        final image = 
                        await controller.takePicture();

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:(context) =>
                            ImagePreviewScreen(
                              imagePath: image.path,
                              )
                            )
                           );
                      },
                      child: Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white,
                          border: Border.all(
                            color: Colors.grey,
                            width: 3,
                          ),
                        ),
                      ),
                    ),
              
                    Spacer(),
              
                    IconButton(
                    onPressed:(){}, 
                    icon:Icon(Icons.flip_camera_android),
                    ),
                    
                    Spacer(),
                ]
              ),
            )
        ],
      ),
    );
  }
}