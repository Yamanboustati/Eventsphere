import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../../../../core/util/app_context.dart';

class MapPage extends StatefulWidget {
  final double initialLat;
  final double initialLng;
  const MapPage({
    super.key,
    required this.initialLat,
    required this.initialLng,
  });

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  late LatLng _currentLatLng;
  late double _currentZoom;
  final MapController _mapController = MapController();

  @override
  void initState() {
    super.initState();
    _currentLatLng = LatLng(widget.initialLat, widget.initialLng);
    _currentZoom = 14.0;
  }

  void _onTap(TapPosition tapPosition, LatLng latlng) {
    setState(() {
      _currentLatLng = latlng;
    });
  }

  void _onConfirm() {
    Navigator.pop(context, _currentLatLng);
  }

  void _zoomIn() {
    setState(() {
      _currentZoom += 1;
    });
    _mapController.move(_currentLatLng, _currentZoom);
  }

  void _zoomOut() {
    setState(() {
      _currentZoom -= 1;
    });
    _mapController.move(_currentLatLng, _currentZoom);
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                context.colors.surfaceContainer,
                context.colors.onSurfaceVariant,
              ],
            ),
          ),
          child: AppBar(
            leading: IconButton(
              icon: Icon(Icons.arrow_back, color: cs.onSecondaryContainer),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text(
              'Please choose a location:',
              style: context.textTheme.titleLarge!.copyWith(
                color: context.colors.onSecondaryContainer,
              ),
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: _currentLatLng,
              initialZoom: 14,
              onPositionChanged: (position, _) {
                _currentLatLng = position.center;
              },
              onTap: _onTap,
            ),
            children: [
              TileLayer(
                urlTemplate:
                    context.isDark
                        ? 'https://basemaps.cartocdn.com/dark_all/{z}/{x}/{y}.png'
                        : 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                subdomains: const ['a', 'b', 'c'],
                userAgentPackageName: 'com.example.project_1_eventsphere',
              ),
            ],
          ),
          Positioned(
            right: 20,
            bottom: 50,
            child: Column(
              children: [
                FloatingActionButton(
                  heroTag: 'zoom_in',
                  mini: true,
                  onPressed: _zoomIn,
                  backgroundColor: context.colors.primary,
                  child: Icon(Icons.zoom_in, color: context.colors.onPrimary),
                ),
                const SizedBox(height: 10),
                FloatingActionButton(
                  heroTag: 'zoom_out',
                  mini: true,
                  onPressed: _zoomOut,
                  backgroundColor: context.colors.primary,
                  child: Icon(Icons.zoom_out, color: context.colors.onPrimary),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Icon(
              Icons.location_pin,
              size: 40,
              color: context.colors.error,
            ),
          ),
          Align(
            alignment: Alignment(0, 0.9),
            child: SizedBox(
              width: 150,
              child: ElevatedButton(
                onPressed: _onConfirm,
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all(
                    context.colors.primary,
                  ),
                ),
                child: Text(
                  "Done",
                  style: context.textTheme.titleMedium!.copyWith(
                    color: context.colors.onPrimary,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
