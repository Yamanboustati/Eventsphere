import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/components/app_bar_widget.dart';
import '../../../../core/components/skeleton.dart';
import '../../../../core/util/app_context.dart';
import '../../../create_event/domain/usecases/send_permission.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../bloc/services_bloc/services_bloc.dart';
import '../bloc/services_bloc/services_event.dart';
import '../bloc/services_bloc/services_state.dart';
import 'my_services_page.dart';

class ServicePermissionPage extends StatefulWidget {
  const ServicePermissionPage({super.key});

  @override
  State<ServicePermissionPage> createState() => _ServicePermissionPageState();
}

class _ServicePermissionPageState extends State<ServicePermissionPage> {
  String? fileContent;
  String permissionType = "service";
  bool isLoading = false;

  final _formKey = GlobalKey<FormState>();

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles();

    if (result != null && result.files.isNotEmpty) {
      setState(() {
        fileContent = result.files.single.path;
      });
    }
  }

  void _sendFile() {
    if (fileContent != null) {
      final params = SendPermissionParams(
        permissionType: permissionType,
        personalIdentityCard: fileContent!,
      );
      context.read<ServicesBloc>().add(SendPermissionEvent(params: params));
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please pick a file first")));
    }
  }

  @override
  void initState() {
    super.initState();
    context.read<ServicesBloc>().add(GetProfileEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ServicesBloc, ServicesState>(
      listener: (context, state) {
        if (state is ProfileLoaded) {
          final profile = state.profile;
          if (profile.canAddServices) {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => MyServicesPage()),
              (route) => route.isFirst,
            );
          }
        }
        if (state is PermissionSent) {
          setState(() => isLoading = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                "file sent, you can add service when the admin accept",
              ),
            ),
          );
          context.pushReplacement(HomePage());
        } else if (state is ServicesError) {
          setState(() => isLoading = false);
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text("Error: ${state.message}")));
        } else if (state is ServicesLoading) {
          setState(() => isLoading = true);
        }
      },
      builder: (context, state) {
        if (state is ProfileChecking) {
          return Scaffold(
            body: const Center(child: CircularProgressIndicator()),
          );
        }
        return Scaffold(
          appBar: AppBarWidget(
            title: "Send Permission",
            onBackPressed: () => context.pop(true),
          ),
          body: _buildForm(context),
        );
      },
    );
  }

  Widget _buildForm(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Spacer(),
            Text(
              "Permission Required",
              style: context.textTheme.titleLarge!.copyWith(
                color: context.colors.onSecondaryContainer,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "we need a prove that you are able to create a public event.",
              style: context.textTheme.displaySmall!.copyWith(
                color: context.colors.onSecondaryContainer,
                fontSize: 17,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "please upload your permission document to continue.",
              style: context.textTheme.displaySmall!.copyWith(
                color: context.colors.onSecondaryContainer,
                fontSize: 17,
                height: 1.5,
              ),
            ),
            Spacer(),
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
                  (fileContent != null)
                      ? 'File Selected'
                      : 'Pick Identity Card File',
                ),
                onPressed: _pickFile,
              ),
            ),
            const SizedBox(height: 15),
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 65,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: context.colors.primary,
                    borderRadius: BorderRadius.circular(25.0),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.35),
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Material(
                    type: MaterialType.button,
                    color: Colors.transparent,
                    clipBehavior: Clip.hardEdge,
                    borderRadius: BorderRadius.circular(25),
                    child: InkWell(
                      splashColor: context.colors.primary.withValues(
                        alpha: 0.25,
                      ),
                      onTap: !isLoading ? _sendFile : null,
                      child: Container(
                        alignment: Alignment.center,
                        child: Text(
                          "Upload File",
                          textAlign: TextAlign.center,
                          style: context.textTheme.titleMedium?.copyWith(
                            color: context.colors.onPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                if (isLoading)
                  Shimmer.fromColors(
                    baseColor: context.colors.primary.withValues(alpha: 0.75),
                    highlightColor: context.colors.secondary.withValues(
                      alpha: 0.25,
                    ),
                    enabled: true,
                    child: const Skeleton(
                      borderRadius: 25.0,
                      height: 65,
                      width: double.infinity,
                      spacing: 0,
                    ),
                  ),
              ],
            ),
            Spacer(),
            Spacer(),
          ],
        ),
      ),
    );
  }
}
