import 'package:camera_app/views/camera_screen.dart';
import'package:flutter/material.dart';
import'package:camera/camera.dart';
import 'package:flutter/services.dart';


late List<CameraDescription> cameras;//2
void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  const lifecycleChannel = MethodChannel('camera_app/lifecycle');
  
  lifecycleChannel.setMethodCallHandler((call) async {
     if (call.method == 'lifecycleEvent') {
     debugPrint('Android Lifecycle: ${call.arguments}');
     }
   });
  
  cameras = await availableCameras();

  runApp(CameraApp());
}

class CameraApp extends StatelessWidget {
  const CameraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CameraScreen(),
    );
  }
}