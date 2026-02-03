import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get/get.dart';

import 'package:peace_radio/feature/course/core/routes/app_routes.dart';
import 'package:peace_radio/feature/course/core/theme/app_color.dart';
import 'package:peace_radio/feature/course/core/widget/loader.dart';
import 'package:peace_radio/feature/course/core/widget/my_button.dart';
import 'package:peace_radio/feature/course/features/auth/viewmodel/auth_provider.dart';
import 'package:peace_radio/feature/course/features/auth/viewmodel/auth_state.dart';
import 'package:peace_radio/feature/course/utils/helper/helper.dart';
import 'package:sms_autofill/sms_autofill.dart';
import 'dart:async';

class OtpVerificationScreen extends ConsumerStatefulWidget {
  final String phoneNumber;
  final String countryCode;

  const OtpVerificationScreen({
    super.key,
    required this.phoneNumber,
    required this.countryCode,
  });

  @override
  ConsumerState createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpVerificationScreen>
    with CodeAutoFill, WidgetsBindingObserver {
  String otp = '';
  Timer? _timeoutTimer;
  bool _isListening = false;

  final List<TextEditingController> _controllers = List.generate(
    4,
    (index) => TextEditingController(),
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initializeSmsListener();
  }

  @override
  void dispose() {
    // Cancel timers and listeners properly
    _timeoutTimer?.cancel();
    _stopListening();
    WidgetsBinding.instance.removeObserver(this);

    // Dispose controllers
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    switch (state) {
      case AppLifecycleState.resumed:
        // Restart listening when app comes back to foreground
        if (!_isListening) {
          _startListeningForOtp();
        }
        break;
      case AppLifecycleState.paused:
      case AppLifecycleState.inactive:
        // Stop listening when app goes to background
        _stopListening();
        break;
      case AppLifecycleState.detached:
        _stopListening();
        break;
      case AppLifecycleState.hidden:
        break;
    }
  }

  Future<void> _initializeSmsListener() async {
    try {
      _startListeningForOtp();

      // Set a timeout to stop listening after 1 minutes
      _timeoutTimer = Timer(const Duration(minutes: 1), () {
        _stopListening();
      });
    } catch (e) {
      debugPrint('Error initializing SMS listener: $e');
      // Continue without SMS autofill if there's an error
    }
  }

  void _stopListening() {
    try {
      if (_isListening) {
        cancel();
        _isListening = false;
        debugPrint('SMS listening stopped');
      }
    } catch (e) {
      debugPrint('Error stopping SMS listener: $e');
    }
  }

  @override
  void codeUpdated() {
    try {
      if (code != null && code!.length == 4 && mounted) {
        setState(() {
          otp = code!;
        });

        // Update text controllers if they exist
        for (int i = 0; i < 4; i++) {
          if (i < code!.length && i < _controllers.length) {
            _controllers[i].text = code![i];
          }
        }

        debugPrint('OTP auto-filled: $code');

        // Stop listening once we get the code
        _stopListening();
      }
    } catch (e) {
      debugPrint('Error in codeUpdated: $e');
    }
  }

  void _startListeningForOtp() {
    try {
      if (!_isListening) {
        listenForCode();
        _isListening = true;
        debugPrint('Started listening for SMS');

        // Get app signature
        SmsAutoFill().getAppSignature
            .then((signature) {
              debugPrint('App Signature: $signature');
            })
            .catchError((e) {
              debugPrint('Error getting app signature: $e');
            });
      }
    } catch (e) {
      debugPrint('Error starting SMS listener: $e');
    }
  }

  void _handleResendOtp() {
    try {
      if (!ref.watch(authNotifierProvider).isLoading) {
        // Stop current listening
        _stopListening();

        // Resend OTP
        ref
            .read(authNotifierProvider.notifier)
            .resendOtp(widget.phoneNumber, widget.countryCode);

        // Restart listening after a brief delay
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) {
            _startListeningForOtp();
          }
        });

        // Reset timeout timer
        _timeoutTimer?.cancel();
        _timeoutTimer = Timer(const Duration(minutes: 5), () {
          _stopListening();
        });
      }
    } catch (e) {
      debugPrint('Error handling resend OTP: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isLoading = ref.watch(authNotifierProvider).isLoading;

    ref.listen(authNotifierProvider, (_, next) {
      if (next is Authenticated) {
        _stopListening();
        Get.offAllNamed(AppRoutes.dashboard);
      }
      if (next is AuthError && mounted) {
        Helper.showSheet(message: next.error, failure: true);
      }
    });

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18.0),
          child: Column(
            children: [
              const Text(
                "Verification",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Center(
                child: Text(
                  'Login OTP sent to your registered number via SMS and WhatsApp',
                  // "We sent an OTP to your Number\n+${widget.countryCode} ${widget.phoneNumber.replaceRange(2, 8, '******')}",
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 40),

              Padding(
                padding: EdgeInsets.symmetric(horizontal: context.width * 0.1),
                child: PinFieldAutoFill(
                  codeLength: 4,
                  autoFocus: true,
                  decoration: BoxLooseDecoration(
                    strokeColorBuilder: const FixedColorBuilder(
                      AppColors.borderColor,
                    ),
                  ),
                  currentCode: otp,
                  onCodeSubmitted: (code) {
                    if (mounted) {
                      setState(() {
                        otp = code;
                      });
                    }
                  },
                  onCodeChanged: (code) {
                    if (mounted) {
                      setState(() {
                        otp = code ?? '';
                      });
                    }
                  },
                ),
              ),

              const SizedBox(height: 40),

              MyButton(
                onTap:
                    otp.length < 4
                        ? null
                        : () {
                          try {
                            FocusScope.of(context).unfocus();
                            _stopListening(); // Stop listening before verification

                            ref
                                .read(authNotifierProvider.notifier)
                                .verifyOtp(
                                  number: widget.phoneNumber,
                                  countryCode: widget.countryCode,
                                  otp: otp,
                                );
                          } catch (e) {
                            debugPrint('Error verifying OTP: $e');
                          }
                        },
                label: 'Confirm',
                child: isLoading ? const Loader() : null,
              ),

              const SizedBox(height: 20),

              RichText(
                text: TextSpan(
                  text: "Didn't receive OTP? ",
                  style: const TextStyle(color: Colors.black87, fontSize: 14),
                  children: [
                    TextSpan(
                      text: "Resend",
                      style: const TextStyle(
                        color: Color(0xFF2B3990),
                        fontWeight: FontWeight.bold,
                      ),
                      recognizer:
                          TapGestureRecognizer()..onTap = _handleResendOtp,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void showAnotherWaySheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20.0,
            vertical: MediaQuery.viewInsetsOf(context).bottom + 60,
          ),
          child: Column(
            spacing: 12,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Get Your Code',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              buildListTile(
                icon: Icons.facebook,
                iconColor: Colors.green,
                title: 'Get Code via WhatsApp',
                onTap: () {
                  Navigator.pop(context);
                  _handleResendOtp();
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildListTile({
    required IconData icon,
    required Color iconColor,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      color: Colors.grey.shade50,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: iconColor.withValues(alpha: 0.2),
          child: Icon(icon, color: iconColor, size: 28),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        subtitle: Text(
          '+${widget.countryCode} ${widget.phoneNumber.replaceRange(2, 8, '******')}',
          style: TextStyle(color: Colors.grey[600], fontSize: 12),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 18,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}
