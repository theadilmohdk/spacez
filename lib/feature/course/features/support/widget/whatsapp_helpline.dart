import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:peace_radio/feature/course/core/service/url_launcher_service.dart';
import 'package:peace_radio/feature/course/core/widget/loader.dart';
import 'package:peace_radio/feature/course/features/support/viewmodel/support_provider.dart';
import 'package:peace_radio/feature/course/utils/constant/assets.dart';

class WhatsappHelplineWidget extends StatelessWidget {
  const WhatsappHelplineWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF25D366), Color(0xFF128C7E)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white38,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(AppAssets.whatsappIcon, height: 30, width: 30),
                const SizedBox(width: 15),
                const Text(
                  'WhatsApp Helpline',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Consumer(
              builder: (context, ref, child) {
                final helpline = ref.watch(whatsAppHelplineProvider);
                return helpline.when(
                  data: (data) {
                    if(data.isEmpty) return const Center(child: Text('No Contacts Available this time'));
                    return Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Column(
                        children: List.generate(
                          data.length,
                          (index) => Card(
                            child: ListTile(
                              onTap: () {
                                UrlLauncherService.launchURL("${data[index]['link']}");
                              },
                              leading: Image.asset(
                                AppAssets.whatsappIcon,
                                height: 30,
                                width: 30,
                              ),
                              title: Text("${data[index]['title']}"),
                              subtitle: Text(data[index]['link'].toString().split('/').last),
                              trailing: const Icon(Icons.arrow_forward_ios_outlined),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  error: (error, stackTrace) => Center(child: Text(error.toString()),),
                  loading: () => const Loader(),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}
