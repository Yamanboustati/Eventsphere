import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../../core/util/app_context.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../pages/password_reset_confirmed_page.dart';

class VerificationFormFromResetPassword extends StatefulWidget {
  final String email;
  const VerificationFormFromResetPassword({super.key, required this.email});

  @override
  State<VerificationFormFromResetPassword> createState() =>
      _VerificationFormFromResetPasswordState();
}

class _VerificationFormFromResetPasswordState
    extends State<VerificationFormFromResetPassword> {
  final TextEditingController _pinCodeController = TextEditingController();
  final FocusNode _pinCodeFocusNode = FocusNode();
  bool isLoading = false;
  String? _otpCode;

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (!mounted) return;
        if (state is AuthLoading) {
          setState(() {
            isLoading = true;
          });
        } else {
          setState(() {
            isLoading = false;
          });
        }
        if (state is AuthOtpSent) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('OTP has sent again!')));
        }
        if (state is AuthPasswordResetOtpVerified) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (!mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Verification successful!')),
            );
            context.pushReplacement(
              PasswordResetConfirmedPage(
                email: widget.email,
                otpcode: _otpCode!,
              ),
            );
          });
        }
        if (state is AuthError) {
          setState(() {
            isLoading = false;
          });
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Column(
        children: [
          Text(
            'Please enter the six-digit code sent to',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 5),
          Text(
            widget.email,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 33),
          SizedBox(
            width: 294,
            child: PinCodeTextField(
              appContext: context,
              length: 6,
              obscureText: false,
              animationType: AnimationType.fade,
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(8),
                fieldHeight: 50,
                fieldWidth: 40,
                activeFillColor: context.colors.onSurface,
                selectedFillColor: context.colors.onSurface,
                inactiveFillColor: context.colors.onSurface,
                activeColor: context.colors.primary,
                selectedColor: context.colors.primary,
                inactiveColor: context.colors.primary,
                disabledColor: context.colors.primary,
                errorBorderColor: context.colors.error,
                borderWidth: 1.5,
                inActiveBoxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.4),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              animationDuration: const Duration(milliseconds: 300),
              backgroundColor: Colors.transparent,
              enableActiveFill: true,
              controller:
                  _pinCodeController.text.isEmpty ? null : _pinCodeController,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.done,
              onCompleted: _onCodeCompleted,
              onChanged: (_) {},
              beforeTextPaste: (text) => true,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  _onResendPressed();
                },
                style: TextButton.styleFrom(
                  minimumSize: Size.zero,
                  padding: EdgeInsets.all(8),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  'resend verify code',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 70),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pinCodeController.dispose();
    _pinCodeFocusNode.dispose();
    super.dispose();
  }

  void _onCodeCompleted(String code) {
    if (!mounted) return;
    _otpCode = code;
    _pinCodeFocusNode.unfocus();
    context.read<AuthBloc>().add(
      AuthResetOtpVerificationRequested(
        email: widget.email,
        otpCode: _otpCode!,
      ),
    );
  }

  void _onResendPressed() {
    if (!mounted) return;
    _pinCodeController.clear();
    context.read<AuthBloc>().add(AuthResendOtpRequested(email: widget.email));
  }
}
