import 'package:flutter/material.dart';
import 'package:flutter_application_2/modules/more/myorders/order-successpage.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class ChangeAddressPage extends StatefulWidget {
  const ChangeAddressPage({super.key});

  @override
  State<ChangeAddressPage> createState() => _ChangeAddressPageState();
}

class _ChangeAddressPageState extends State<ChangeAddressPage> {
  GoogleMapController? mapController;

  final LatLng currentLocation = const LatLng(
    40.6782,
    -73.9442,
  ); // Brooklyn مثال

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      /// APP BAR
      appBar: AppBar(
        title: const Text("Change Address"),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xff4A4B4D),
        elevation: 0,
      ),

      body: Column(
        children: [
          /// MAP SECTION
          Expanded(
            child: Stack(
              children: [
                /// REAL GOOGLE MAP
                GoogleMap(
                  initialCameraPosition: CameraPosition(
                    target: currentLocation,
                    zoom: 14,
                  ),
                  onMapCreated: (controller) {
                    mapController = controller;
                  },
                  markers: {
                    Marker(
                      markerId: const MarkerId("current"),
                      position: currentLocation,
                    ),
                  },
                  myLocationEnabled: true,
                  myLocationButtonEnabled: false,
                ),

                /// ORANGE PIN (UI overlay فوق الماب)
                const Center(
                  child: Icon(
                    Icons.location_pin,
                    size: 60,
                    color: Color(0xFFFC6011),
                  ),
                ),

                /// CURRENT LOCATION CARD
                Positioned(
                  bottom: 160,
                  left: 20,
                  right: 20,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFC6011),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Your Current Location",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          "653 Nostrand Ave, Brooklyn, NY 11216",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          /// BOTTOM PANEL
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// SEARCH BAR
                TextField(
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search),
                    hintText: "Search Address",
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                /// SAVED PLACE
                const Row(
                  children: [
                    Icon(Icons.bookmark_border),
                    SizedBox(width: 10),
                    Expanded(child: Text("Choose a saved place")),
                    Icon(Icons.arrow_forward_ios, size: 16),
                  ],
                ),

                const SizedBox(height: 15),

                /// RECENT LOCATION
                const Row(
                  children: [
                    Icon(Icons.location_on, color: Color(0xFFFC6011)),
                    SizedBox(width: 10),
                    Expanded(child: Text("653 Nostrand Ave, Brooklyn")),
                  ],
                ),

                const SizedBox(height: 15),

                /// CONFIRM BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const OrderSuccessPage(),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFC6011),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Confirm Location",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
