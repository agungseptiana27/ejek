import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:go_router/go_router.dart';
import 'package:my_ca/core/theme/core_theme.dart';

class AddressSelectionPage extends StatefulWidget {
  const AddressSelectionPage({super.key});

  @override
  State<AddressSelectionPage> createState() => _AddressSelectionPageState();
}

class _AddressSelectionPageState extends State<AddressSelectionPage> {
  final Completer<GoogleMapController> _controller = Completer();
  
  // Coordinates for Menes, Pandeglang Area
  static const LatLng _initialPosition = LatLng(-6.3986, 105.9254);
  
  // Define allowed zones (Center Point, Radius in Meters, Name)
  final List<AllowedZone> _allowedZones = [
    AllowedZone(name: 'Alun-alun Menes', center: const LatLng(-6.3986, 105.9254), radius: 2000), // 2km radius around Alun-alun
    AllowedZone(name: 'Cimanying', center: const LatLng(-6.3850, 105.9300), radius: 1500),      // Estimated location
    AllowedZone(name: 'SMA 4 Pandeglang', center: const LatLng(-6.3900, 105.9100), radius: 1000), // Estimated
    AllowedZone(name: 'ICMA', center: const LatLng(-6.4050, 105.9200), radius: 1000),             // Estimated
  ];

  LatLng _currentPosition = _initialPosition;
  bool _isLocationValid = true;
  String? _locationError;
  bool _isLoading = false;
  final Set<Circle> _circles = {};

  @override
  void initState() {
    super.initState();
    _createZoneCircles();
  }

  void _createZoneCircles() {
    for (var zone in _allowedZones) {
      _circles.add(
        Circle(
          circleId: CircleId(zone.name),
          center: zone.center,
          radius: zone.radius,
          fillColor: CoreTheme.primary.withOpacity(0.1),
          strokeColor: CoreTheme.primary.withOpacity(0.5),
          strokeWidth: 1,
        ),
      );
    }
  }

  void _onCameraMove(CameraPosition position) {
    _currentPosition = position.target;
  }

  void _onCameraIdle() {
    _validateLocation(_currentPosition);
  }

  void _validateLocation(LatLng position) {
    bool isValid = false;
    String? error;

    for (var zone in _allowedZones) {
      double distance = Geolocator.distanceBetween(
        position.latitude,
        position.longitude,
        zone.center.latitude,
        zone.center.longitude,
      );
      
      if (distance <= zone.radius) {
        isValid = true;
        break;
      }
    }

    if (!isValid) {
      error = 'Lokasi ini diluar jangkauan layanan kami.\nLayanan hanya tersedia di area: ${_allowedZones.map((e) => e.name).join(", ")}';
    }

    setState(() {
      _isLocationValid = isValid;
      _locationError = error;
    });
  }

  Future<void> _handleConfirm() async {
    if (!_isLocationValid) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_locationError ?? 'Lokasi tidak valid'),
          backgroundColor: CoreTheme.error,
        ),
      );
      return;
    }

    // Logic to save address or return result
    // For now simulate fetching address
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1)); // Mock geocoding delay
    setState(() => _isLoading = false);

    if (mounted) {
      context.pop('Jl. Menes - Labuan No. 123 (Dipilih dari Peta)');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CoreTheme.background,
      body: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: const CameraPosition(
              target: _initialPosition,
              zoom: 14,
            ),
            onMapCreated: (GoogleMapController controller) {
              _controller.complete(controller);
            },
            onCameraMove: _onCameraMove,
            onCameraIdle: _onCameraIdle,
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
            zoomControlsEnabled: false,
            circles: _circles,
          ),
          
          // Pin Marker (Always Center)
          Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 35), // Adjust for pin tip
              child: Icon(
                Icons.location_on,
                size: 45,
                color: _isLocationValid ? CoreTheme.primary : CoreTheme.error,
              ),
            ),
          ),
          
          // Back Button
          Positioned(
            top: 50,
            left: 16,
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: CoreTheme.textPrimary),
                onPressed: () => context.pop(),
              ),
            ),
          ),

          // Bottom Sheet
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: CoreTheme.surface,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: Offset(0, -5),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pilih Lokasi Pengiriman',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: CoreTheme.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  if (_isLocationValid)
                     Row(
                      children: const [
                        Icon(Icons.check_circle, color: CoreTheme.primary, size: 20),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Lokasi dalam jangkauan layanan',
                            style: TextStyle(color: CoreTheme.primary),
                          ),
                        ),
                      ],
                    )
                  else
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          const Icon(Icons.error, color: CoreTheme.error, size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _locationError ?? 'Lokasi tidak valid',
                              style: const TextStyle(color: CoreTheme.error, fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                  const SizedBox(height: 16),
                  
                  // Address Form (Mock)
                  TextField(
                    decoration: InputDecoration(
                      hintText: 'Detail alamat (cth: Rumah warna biru)',
                      prefixIcon: const Icon(Icons.edit_location),
                      filled: true,
                      fillColor: Colors.grey[100],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isLocationValid && !_isLoading ? _handleConfirm : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: CoreTheme.primary,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                            )
                          : const Text(
                              'Konfirmasi Lokasi',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AllowedZone {
  final String name;
  final LatLng center;
  final double radius; // meters

  AllowedZone({
    required this.name,
    required this.center,
    required this.radius,
  });
}
