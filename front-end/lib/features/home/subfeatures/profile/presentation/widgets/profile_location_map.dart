import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../../../../core/util/app_context.dart';

class ProfileLocationMap extends StatelessWidget {
  final double? latitude;
  final double? longitude;

  const ProfileLocationMap({
    super.key,
    this.latitude,
    this.longitude,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Container(
        height: 160,
        width: 160,
        decoration: BoxDecoration(
          border: Border.all(
            color: context.colors.primary,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              offset: const Offset(2, 2),
              blurRadius: 10,
            ),
          ],
        ),
        child: latitude != null && longitude != null
            ? _buildMap(context)
            : _buildNoLocation(context),
      ),
    );
  }

  Widget _buildMap(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: FlutterMap(
        options: MapOptions(
          initialCenter: LatLng(latitude!, longitude!),
          initialZoom: 13,
          interactionOptions: const InteractionOptions(
            flags: InteractiveFlag.none,
          ),
        ),
        children: [
          TileLayer(
            urlTemplate: context.isDark
                ? 'https://basemaps.cartocdn.com/dark_all/{z}/{x}/{y}.png'
                : 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.project_1_eventsphere',
            subdomains: const ['a', 'b', 'c'],
          ),
          MarkerLayer(
            markers: [
              Marker(
                width: 40,
                height: 40,
                point: LatLng(latitude!, longitude!),
                child: const Icon(
                  Icons.location_pin,
                  color: Colors.red,
                  size: 40,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNoLocation(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: context.colors.tertiary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        'Location not available',
        style: TextStyle(
          color: context.colors.onSecondaryContainer,
        ),
      ),
    );
  }
}