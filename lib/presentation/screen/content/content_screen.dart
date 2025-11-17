import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:service_app/presentation/enum/content_page_type.dart';
import 'package:service_app/presentation/screen/content/provider/content_notifier.dart';
import 'package:service_app/presentation/widget/custom_app_bar.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:service_app/presentation/widget/loading.dart';

import 'package:url_launcher/url_launcher.dart';

@RoutePage()
class ContentScreen extends ConsumerStatefulWidget {
  const ContentScreen(this.type, {super.key});

  final ContentPageType type;

  @override
  ConsumerState<ContentScreen> createState() => _ContentScreenState();
}

class _ContentScreenState extends ConsumerState<ContentScreen> {
  String get _title {
    switch (widget.type) {
      case ContentPageType.contactUs:
        return 'Contact Us';
      case ContentPageType.privacy:
        return 'Privacy Policy';
      case ContentPageType.aboutUs:
        return 'About Us';
    }
  }

  void getData() {
    Future.microtask(() {
      switch (widget.type) {
        case ContentPageType.contactUs:
          ref.read(contentProvider.notifier).getContactUs();
          break;
        case ContentPageType.privacy:
          ref.read(contentProvider.notifier).getPrivacy();
          break;
        case ContentPageType.aboutUs:
          ref.read(contentProvider.notifier).getAboutUs();
          break;
      }
    });
  }

  @override
  void initState() {
    getData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(contentProvider);

    return Scaffold(
      appBar: CustomAppBar(title: _title),
      body: state.isLoading
          ? Loading()
          : SingleChildScrollView(
              child: Html(
                data: switch (widget.type) {
                  ContentPageType.contactUs => state.contactUs ?? '',
                  ContentPageType.privacy => state.privacy ?? '',
                  ContentPageType.aboutUs => state.aboutUs ?? '',
                },
                style: {
                  "body": Style(
                    fontSize: FontSize(16.0),
                    lineHeight: LineHeight(1.4),
                  ),
                },
                onLinkTap: (url, attributes, element) {
                  if (url != null) {
                    launchUrl(
                      Uri.parse(url),
                      mode: LaunchMode.externalApplication,
                    );
                  }
                },
              ),
            ),
    );
  }
}
