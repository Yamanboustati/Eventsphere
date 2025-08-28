import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../../../home/subfeatures/profile/presentation/pages/map_page.dart';
import '../../domain/usecases/update_event.dart';
import '../bloc/my_event_details_bloc.dart';
import '../bloc/my_event_details_event.dart';
import '../bloc/my_event_details_state.dart';
import '../widgets/edit_event_form.dart';

class EditEventPage extends StatefulWidget {
  final int eventId;

  const EditEventPage({super.key, required this.eventId});

  @override
  State<EditEventPage> createState() => _EditEventPageState();
}

class _EditEventPageState extends State<EditEventPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  bool isLoading = false;
  double? _latitude;
  double? _longitude;
  File? _pickedImage;
  DateTime? _pickedStartDateTime;
  DateTime? _pickedEndDateTime;

  Future<void> _pickDateTime({required bool isStart}) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: context.colors.secondary,
              onPrimary: context.colors.onSurface,
              onSurface: context.colors.onSecondaryContainer,
              surface: context.colors.onSurface,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: context.colors.secondary,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (!mounted) return;
    if (pickedDate != null) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: TimeOfDay.now(),
        builder: (context, child) {
          return Theme(
            data: Theme.of(context).copyWith(
              colorScheme: ColorScheme.light(
                primary: context.colors.secondary,
                onPrimary: context.colors.onSurface,
                onSurface: context.colors.onSecondaryContainer,
                surface: context.colors.onSurface,
              ),
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor: context.colors.secondary,
                ),
              ),
              timePickerTheme: TimePickerThemeData(
                dayPeriodColor: context.colors.secondary,
                dayPeriodTextColor: context.colors.onSecondaryContainer,
              ),
            ),
            child: child!,
          );
        },
      );

      if (pickedTime != null) {
        final DateTime combinedDateTime = DateTime(
          pickedDate.year,
          pickedDate.month,
          pickedDate.day,
          pickedTime.hour,
          pickedTime.minute,
        );

        setState(() {
          if (isStart) {
            _pickedStartDateTime = combinedDateTime;
          } else {
            _pickedEndDateTime = combinedDateTime;
          }
        });
      }
    }
  }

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
    final params = UpdateEventParams(
      eventId: widget.eventId.toString(),
      title: _titleController.text.trim(),
      description:
          _descController.text.trim().isEmpty
              ? null
              : _descController.text.trim(),
      latitude: _latitude,
      longitude: _longitude,
      bannerImage: _pickedImage?.path,
      startDatetime: _pickedStartDateTime?.toIso8601String(),
      endDatetime: _pickedEndDateTime?.toIso8601String(),
    );
    context.read<MyEventDetailsBloc>().add(UpdateMyEventEvent(params: params));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: 'Edit Event:',
        onBackPressed: () => Navigator.pop(context),
      ),
      body: BlocListener<MyEventDetailsBloc, MyEventDetailsState>(
        listener: (context, state) {
          if (state is MyEventUpdated) {
            setState(() => isLoading = false);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Event Updated!')));
            context.pop(true);
          } else if (state is MyEventDetailsLoading) {
            setState(() => isLoading = true);
          } else if (state is MyEventDetailsError) {
            setState(() => isLoading = false);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: EditEventForm(
          formKey: _formKey,
          titleController: _titleController,
          descController: _descController,
          latitude: _latitude,
          longitude: _longitude,
          pickedImage: _pickedImage,
          isLoading: isLoading,
          pickedStartDateTime: _pickedStartDateTime,
          pickedEndDateTime: _pickedEndDateTime,
          onPickLocation: _pickLocation,
          onPickImage: _pickImage,
          onSubmit: _submit,
          onPickStartDateTime: () => _pickDateTime(isStart: true),
          onPickEndDateTime: () => _pickDateTime(isStart: false),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }
}
