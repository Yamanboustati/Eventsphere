import 'dart:io';

import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/components/app_button.dart';
import '../../../../core/util/app_context.dart';

class AddServiceForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController descController;
  final double? latitude;
  final double? longitude;
  final File? pickedImage;
  final bool isLoading;
  final VoidCallback onPickLocation;
  final VoidCallback onPickImage;
  final VoidCallback onSubmit;

  const AddServiceForm({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.descController,
    required this.latitude,
    required this.longitude,
    required this.pickedImage,
    required this.isLoading,
    required this.onPickLocation,
    required this.onPickImage,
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
              'services.enterServiceInfo'.tr(),
              style: context.textTheme.bodyMedium!.copyWith(
                color: context.colors.onSecondaryContainer,
              ),
            ),
            const SizedBox(height: 36),
            TextFormField(
              controller: nameController,
              decoration: _inputDecoration(
                context,
                hintText: 'services.serviceName'.tr(),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'validation.nameRequired'.tr();
                }
                return null;
              },
            ),
            const SizedBox(height: 35),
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
                      ? 'services.locationSelected'.tr()
                      : 'services.selectLocation'.tr(),
                ),
                onPressed: onPickLocation,
              ),
            ),
            const SizedBox(height: 35),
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
                  (pickedImage != null)
                      ? 'services.photoSelected'.tr()
                      : 'services.pickPhoto'.tr(),
                ),
                onPressed: onPickImage,
              ),
            ),
            const SizedBox(height: 35),
            TextFormField(
              controller: descController,
              decoration: _inputDecoration(
                context,
                hintText: 'services.description'.tr(),
              ),
              maxLines: 7,
            ),
            const SizedBox(height: 44),
            AppButton(
              onPressed: onSubmit,
              isLoading: isLoading,
              text: 'services.addService'.tr(),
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
