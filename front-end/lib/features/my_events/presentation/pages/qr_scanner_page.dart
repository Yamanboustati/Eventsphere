import 'package:eventsphere/core/util/app_context.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';

import '../../../../core/config/app_config.dart';
import '../../domain/usecases/check_in.dart';
import '../bloc/qr_bloc.dart';
import '../bloc/qr_event.dart';
import '../bloc/qr_state.dart';

class QrScannerPage extends StatefulWidget {
  final int eventId;
  const QrScannerPage({super.key, required this.eventId});

  @override
  State<QrScannerPage> createState() => _QrScannerPageState();
}

class _QrScannerPageState extends State<QrScannerPage> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;

  @override
  void reassemble() {
    super.reassemble();
    controller?.pauseCamera();
    controller?.resumeCamera();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<QrBloc, QrState>(
        listener: (context, state) {
          if (state is QrSuccess) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
            controller?.resumeCamera();
            context.pop(true);
          } else if (state is QrFailure) {
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.error)));
            controller?.resumeCamera();
          }
        },
        builder: (context, state) {
          return Stack(
            children: [
              QRView(
                key: qrKey,
                onQRViewCreated: _onQRViewCreated,
                overlay: QrScannerOverlayShape(
                  borderColor: Colors.blue,
                  borderRadius: 10,
                  borderLength: 30,
                  borderWidth: 8,
                  cutOutSize: 250,
                ),
              ),
              if (state is QrLoading)
                const Center(child: CircularProgressIndicator()),
              Positioned(
                top: 50,
                left: 20,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    controller.scannedDataStream.listen((scanData) {
      if (scanData.code != null && mounted) {
        final token = scanData.code!.replaceFirst(
          "${AppConfig.baseUrl}/storage/",
          "",
        );
        context.read<QrBloc>().add(
          QrScannedEvent(CheckInParams(token: token, eventId: widget.eventId)),
        );
        controller.pauseCamera();
      }
    });
  }
}
