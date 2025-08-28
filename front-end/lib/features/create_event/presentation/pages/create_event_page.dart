import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/util/app_context.dart';
import '../../../home/subfeatures/profile/presentation/pages/map_page.dart';
import '../../domain/usecases/create_event.dart';
import '../../domain/usecases/create_order.dart';
import '../bloc/create_event_bloc.dart';
import '../bloc/create_event_event.dart';
import '../bloc/create_event_state.dart';
import '../widgets/create_event_form.dart';
import 'orders_categories_page.dart';

// ignore: must_be_immutable
class CreateEventPage extends StatefulWidget {
  final bool isVenueSelected;
  final int categoryId;
  final String type;
  late int? serviceId;
  late int? productId;

  CreateEventPage({
    super.key,
    required this.isVenueSelected,
    required this.categoryId,
    required this.type,
    this.serviceId,
    this.productId,
  });

  @override
  State<CreateEventPage> createState() => _CreateEventPageState();
}

class _CreateEventPageState extends State<CreateEventPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  bool isLoading = false;
  int? eventId;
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
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_pickedStartDateTime == null || _pickedEndDateTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select both Start and End Date & Time"),
        ),
      );
      return;
    }

    final params = CreateEventParams(
      categoryId: widget.categoryId,
      type: widget.type,
      title: _titleController.text.trim(),
      description:
          _descController.text.trim().isEmpty
              ? null
              : _descController.text.trim(),
      latitude: _latitude,
      longitude: _longitude,
      bannerImage: _pickedImage?.path,
      startDatetime: _pickedStartDateTime!.toIso8601String(),
      endDatetime: _pickedEndDateTime!.toIso8601String(),
    );
    context.read<CreateEventBloc>().add(CreateOneEventEvent(params: params));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        title: 'Create Event:',
        onBackPressed: () => context.pop(true),
      ),
      body: BlocListener<CreateEventBloc, CreateEventState>(
        listener: (context, state) {
          if (state is EventCreated) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(const SnackBar(content: Text('Event Created!')));
            eventId = int.tryParse(state.id);
            if (widget.serviceId != null && widget.productId != null) {
              context.read<CreateEventBloc>().add(
                CreateOrderEvent(
                  params: CreateOrderParams(
                    serviceId: widget.serviceId!,
                    eventId: int.tryParse(state.id)!,
                    products: [
                      OrderParam(orderId: widget.productId!, quantity: 1),
                    ],
                  ),
                ),
              );
            } else {
              setState(() => isLoading = false);
              context.pushReplacement(
                OrdersCategoriesPage(
                  eventId: eventId!,
                  type: widget.type,
                  isFromMyEvent: false,
                ),
              );
            }
          } else if (state is OrderCreated) {
            setState(() => isLoading = false);
            context.pushReplacement(
              OrdersCategoriesPage(
                eventId: eventId!,
                type: widget.type,
                isFromMyEvent: false,
              ),
            );
          } else if (state is CreateEventLoading) {
            setState(() => isLoading = true);
          } else if (state is CreateEventError) {
            setState(() => isLoading = false);
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: CreateEventForm(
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
          isVenueSelected: widget.isVenueSelected,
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
