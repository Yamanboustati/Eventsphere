import 'dart:io';

import 'package:flutter/material.dart';

import '../../../../core/components/app_button.dart';
import '../../../../core/util/app_context.dart';

class EditEventForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController titleController;
  final TextEditingController descController;
  final double? latitude;
  final double? longitude;
  final File? pickedImage;
  final bool isLoading;
  final DateTime? pickedStartDateTime;
  final DateTime? pickedEndDateTime;
  final VoidCallback onPickStartDateTime;
  final VoidCallback onPickEndDateTime;
  final VoidCallback onPickLocation;
  final VoidCallback onPickImage;
  final VoidCallback onSubmit;

  const EditEventForm({
    super.key,
    required this.formKey,
    required this.titleController,
    required this.descController,
    required this.latitude,
    required this.longitude,
    required this.pickedImage,
    required this.isLoading,
    required this.onPickLocation,
    required this.onPickStartDateTime,
    required this.onPickEndDateTime,
    required this.onPickImage,
    required this.pickedStartDateTime,
    required this.pickedEndDateTime,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(26),
      child: Form(
        key: formKey,
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              "you can edit whatever you want:",
              style: context.textTheme.bodyMedium!.copyWith(
                color: context.colors.onSecondaryContainer,
              ),
            ),
            const SizedBox(height: 36),
            TextFormField(
              controller: titleController,
              decoration: _inputDecoration(context, hintText: 'Event Name'),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(320, 50),
                  backgroundColor: context.colors.tertiary,
                  foregroundColor: context.colors.onSecondaryContainer,
                ),
                icon: const Icon(Icons.location_on),
                label: Text(
                  (latitude != null && longitude != null)
                      ? 'Location Selected'
                      : 'Select Location on Map',
                ),
                onPressed: onPickLocation,
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(320, 50),
                  backgroundColor: context.colors.tertiary,
                  foregroundColor: context.colors.onSecondaryContainer,
                ),
                icon: const Icon(Icons.photo),
                label: Text(
                  (pickedImage != null) ? 'Photo Selected' : 'Pick a Photo',
                ),
                onPressed: onPickImage,
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(320, 50),
                  backgroundColor: context.colors.tertiary,
                  foregroundColor: context.colors.onSecondaryContainer,
                ),
                icon: const Icon(Icons.calendar_today),
                label: Text(
                  (pickedStartDateTime != null)
                      ? 'Date & Time Selected: ${pickedStartDateTime!.toLocal()}'
                      : 'Select Date & Time',
                ),
                onPressed: onPickStartDateTime,
              ),
            ),
            const SizedBox(height: 15),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  fixedSize: const Size(320, 50),
                  backgroundColor: context.colors.tertiary,
                  foregroundColor: context.colors.onSecondaryContainer,
                ),
                icon: const Icon(Icons.calendar_today),
                label: Text(
                  (pickedEndDateTime != null)
                      ? 'Date & Time Selected: ${pickedEndDateTime!.toLocal()}'
                      : 'Select Date & Time',
                ),
                onPressed: onPickEndDateTime,
              ),
            ),
            const SizedBox(height: 15),
            TextFormField(
              controller: descController,
              decoration: _inputDecoration(context, hintText: 'Description'),
              maxLines: 7,
            ),
            const SizedBox(height: 44),
            AppButton(
              onPressed: onSubmit,
              isLoading: isLoading,
              text: 'Edit Event',
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(
    BuildContext context, {
    required String hintText,
  }) {
    return InputDecoration(
      border: InputBorder.none,
      hintText: hintText,
      hintStyle: TextStyle(color: context.colors.onTertiary),
      filled: true,
      fillColor: context.colors.tertiary,
    );
  }
}
