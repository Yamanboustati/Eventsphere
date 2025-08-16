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
  final DateTime? pickedDateTime;
  final VoidCallback onPickDateTime;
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
    required this.onPickDateTime,
    required this.onPickImage,
    required this.pickedDateTime,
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
            const SizedBox(height: 25),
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
            const SizedBox(height: 25),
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
            const SizedBox(height: 25),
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
                  (pickedDateTime != null)
                      ? 'Date & Time Selected: ${pickedDateTime!.toLocal()}'
                      : 'Select Date & Time',
                ),
                onPressed: onPickDateTime,
              ),
            ),
            const SizedBox(height: 25),
            TextFormField(
              controller: descController,
              decoration: _inputDecoration(context, hintText: 'Description'),
              maxLines: 7,
            ),
            const SizedBox(height: 44),
            AppButton(
              onPressed: onSubmit,
              isLoading: isLoading,
              text: 'Edit Service',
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
