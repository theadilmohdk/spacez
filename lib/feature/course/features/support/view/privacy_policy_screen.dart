import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:peace_radio/feature/course/core/widget/app_app_bar.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  final String? html;

  const PrivacyPolicyScreen({super.key, this.html});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const AppAppBar(title: 'Privacy Policy',showBack: true,action: SizedBox(width: 50),),
          SingleChildScrollView(
            child: Html(
              data: html,
              style: {"p": Style(fontSize: FontSize(17))},
            ),
          ),
        ],
      ),
    );
  }
}
