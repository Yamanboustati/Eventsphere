import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../../../home/subfeatures/profile/presentation/pages/map_page.dart';
import '../../domain/usecases/add_service.dart';
import '../bloc/service_details_bloc/service_details_bloc.dart';
import '../bloc/service_details_bloc/service_details_event.dart';
import '../bloc/service_details_bloc/service_details_state.dart';
import '../widgets/add_service_form.dart';

class AddServicePage extends StatefulWidget {
  final int categoryId;

  const AddServicePage({super.key, required this.categoryId});

  @override
  State<AddServicePage> createState() => _AddServicePageState();
}

class _AddServicePageState extends State<AddServicePage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descController = TextEditingController();

  bool isLoading = false;
  double? _latitude;
  double? _longitude;
  File? _pickedImage;

  Future<void> _pickLocation() async {
    dynamic result = await context.push(
      MapPage(initialLat: 33.5132, initialLng: 36.2768),
    );
    if (result != null) {
      setState(() {
        _latitude = result.latitude;
        _longitude = result.longitude;
      });
    }
  }

  Future<void> _pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _pickedImage = File(picked.path);
      });
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final params = AddServiceParams(
        categoryId: widget.categoryId,
        name: _nameController.text.trim(),
        description:
            _descController.text.trim().isEmpty
                ? null
                : _descController.text.trim(),
        latitude: _latitude,
        longitude: _longitude,
        photo: _pickedImage?.path,
      );
      context.read<ServiceDetailsBloc>().add(AddServiceEvent(params: params));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: 'services.addService'.tr(),
        onBackPressed: () => context.pop(),
      ),
      body: BlocListener<ServiceDetailsBloc, ServiceDetailsState>(
        listener: (context, state) {
          if (state is ServiceAdded) {
            setState(() => isLoading = false);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('services.serviceAdded'.tr())),
            );
            context.pop(true);
          } else if (state is ServiceDetailsLoading) {
            setState(() => isLoading = true);
          } else if (state is ServiceDetailsError) {
            setState(() => isLoading = false);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: AddServiceForm(
          formKey: _formKey,
          nameController: _nameController,
          descController: _descController,
          latitude: _latitude,
          longitude: _longitude,
          pickedImage: _pickedImage,
          isLoading: isLoading,
          onPickLocation: _pickLocation,
          onPickImage: _pickImage,
          onSubmit: _submit,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descController.dispose();
    super.dispose();
  }
}
