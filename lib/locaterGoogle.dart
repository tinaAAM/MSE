import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:mse/Dash.dart';
import 'package:mse/applocal.dart';
import 'package:mse/config.dart';

import 'closedart.dart';

class LocaterGoogle extends StatefulWidget {
  const LocaterGoogle({Key? key}) : super(key: key);

  @override
  State<LocaterGoogle> createState() => _LocaterGoogleState();
}

class _LocaterGoogleState extends State<LocaterGoogle> {
  late BitmapDescriptor myIcon;
  bool load = false;
  Set<Marker> _createMarker() {
    return {
      Marker(
        //  icon: myIcon,
        markerId: MarkerId("Aldamer"),
        position: LatLng(17.6279090, 33.9936870),
        infoWindow: InfoWindow(title: 'Aldamer'),
      ),
      Marker(
        markerId: MarkerId("Alfao"),
        position: LatLng(14.1162710, 34.0969050),
        infoWindow: InfoWindow(title: 'Alfao'),
      ),
      Marker(
        markerId: MarkerId("Senar"),
        position: LatLng(13.5419300, 33.6067660),
        infoWindow: InfoWindow(title: 'Senar'),
      ),
      Marker(
        markerId: MarkerId("Rahad"),
        position: LatLng(12.7226510, 30.6361050),
        infoWindow: InfoWindow(title: 'Rahad'),
      ),
      Marker(
        markerId: MarkerId("Alobied"),
        position: LatLng(13.2185700, 30.2286610),
        infoWindow: InfoWindow(title: 'Alobied'),
      ),
      Marker(
        markerId: MarkerId("Medani"),
        position: LatLng(14.3929450, 33.5059200),
        infoWindow: InfoWindow(title: 'Medani'),
      ),
      Marker(
        markerId: MarkerId("Damazin"),
        position: LatLng(11.7950140, 34.3528020),
        infoWindow: InfoWindow(title: 'Damazin'),
      ),
      Marker(
        markerId: MarkerId("Alginina"),
        position: LatLng(13.4339630, 22.4240000),
        infoWindow: InfoWindow(title: 'Alginina'),
      ),
      Marker(
        markerId: MarkerId("Halfa"),
        position: LatLng(11.7962480, 34.3537620),
        infoWindow: InfoWindow(title: 'Halfa'),
      ),
      Marker(
        markerId: MarkerId("Atbra"),
        position: LatLng(11.7962480, 34.3537620),
        infoWindow: InfoWindow(title: 'Atbra'),
      ),
      Marker(
        markerId: MarkerId("Nyala"),
        position: LatLng(12.0721920, 24.9015620),
        infoWindow: InfoWindow(title: 'Nyala'),
      ),
    };
  }

  Future<Position> _getGeoLocationPosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Location services are not enabled don't continue
      // accessing the position and request users of the
      // App to enable the location services.
      await Geolocator.openLocationSettings();
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      // Permissions are denied forever, handle appropriately.
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }
    position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.bestForNavigation);
    // When we reach here, permissions are granted and we can
    // continue accessing the position of the device.
    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.bestForNavigation);
  }

  late Position position;
  @override
  void initState() {
    super.initState();

    /*   BitmapDescriptor.fromAssetImage(
            ImageConfiguration(size: Size(20, 20)), 'assets/MSE.png')
        .then((onValue) {
      setState(() {
        myIcon = onValue;
        load = true;
      });
    });*/
    WidgetsBinding.instance!.addPostFrameCallback((_) {
      _getGeoLocationPosition().then((value) {
        setState(() {
          load = true;
        });
      });
    });
    // position =_getGeoLocationPosition();
  }

  Widget build(BuildContext context) {
    return WillPopScope(
        onWillPop: new closeDart(context).onBackPressed,
        child: Scaffold(
            resizeToAvoidBottomInset: false,
            body: Container(
                height: SizeConfig.heightMultiplier! * 100,
                width: SizeConfig.widthMultiplier! * 100,
                margin: EdgeInsets.only(
                  left: SizeConfig.widthMultiplier! * 2,
                  right: SizeConfig.widthMultiplier! * 2,
                  bottom: SizeConfig.heightMultiplier!,
                ),
                child: Column(
                  children: [
                    Directionality(
                      //textDirection: TextDirection.LTR,
                      textDirection: TextDirection.ltr,

                      child: Container(
                          margin: EdgeInsets.only(
                              top: SizeConfig.heightMultiplier! * 4,
                              left: SizeConfig.widthMultiplier!,
                              right: SizeConfig.widthMultiplier!,
                              bottom: SizeConfig.heightMultiplier! * 4),
                          width: SizeConfig.widthMultiplier! * 100,
                          height: SizeConfig.heightMultiplier! * 8,
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment
                                .start, //Center Row contents horizontally,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Align(
                                alignment: Alignment.center,
                                child: IconButton(
                                  onPressed: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) => Dash()));
                                  },
                                  icon: Icon(Icons.arrow_back_ios_sharp,
                                      color: Colors.white,
                                      size:
                                          SizeConfig.imageSizeMultiplier! * 5),
                                ),
                              ),
                              Expanded(
                                  flex: 5,
                                  child: Container(
                                      // color: Colors.amber,
                                      child: Align(
                                    alignment: Alignment.center,
                                    child: Text(
                                      "${getLang(context, "Locator")} (${_createMarker().length})",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize:
                                              SizeConfig.textMultiplier! * 2.5,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: 'Arial'),
                                    ),
                                  ))),
                              Spacer(),
                            ],
                          )),
                    ),
                    Container(
                        height: SizeConfig.heightMultiplier! * 82,
                        width: SizeConfig.widthMultiplier! * 90,
                        child: load
                            ? GoogleMap(
                                // onMapCreated: _onMapCreated,
                                myLocationEnabled: true,
                                initialCameraPosition: CameraPosition(
                                  target: LatLng(
                                      position.latitude, position.longitude),
                                  zoom: 6,
                                ),
                                markers: _createMarker(),
                              )
                            : Center(
                                child: Container(
                                width: SizeConfig.widthMultiplier! * 100,
                                height: SizeConfig.heightMultiplier! * 50,
                                //  color: Colors.red,
                                alignment: Alignment.center,
                                child: Container(
                                    child: CircularProgressIndicator(
                                  valueColor: new AlwaysStoppedAnimation<Color>(
                                      Colors.red), //choose your own color
                                )),
                              )))
                  ],
                ))));
  }
}
