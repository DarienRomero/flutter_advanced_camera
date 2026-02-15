import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

class FlutterAdvancedCamera extends StatefulWidget {
  const FlutterAdvancedCamera({super.key});

  @override
  State<FlutterAdvancedCamera> createState() => _FlutterAdvancedCameraState();
}

class _FlutterAdvancedCameraState extends State<FlutterAdvancedCamera> {
  late CameraController _cameraController;
  late List<CameraDescription> cameras;

  @override
  void initState() {
    super.initState();
    loadCameras();
  }

  Future<bool> loadCameras() async {
    cameras = await availableCameras();
    if(cameras.isEmpty) return false;
    _cameraController = CameraController(cameras.first, ResolutionPreset.high);
    return true;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: FutureBuilder<bool>(
          future: loadCameras(), 
          builder: (context, snapshot) {
            if(snapshot.hasError){
              return Container();
            }else if(!snapshot.hasData){
              return Container();
            }else if(!snapshot.data!){
              return Container();
            }else{
              return CameraPreview(_cameraController);
            }
          },
        ),
      )
    );
    
  }
}