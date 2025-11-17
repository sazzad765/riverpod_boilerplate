import 'package:service_app/domain/model/auth/user_response.dart';

class ContentState {
  final String? aboutUs;
  final String? privacy;
  final String? contactUs;
  final bool isLoading;

  const ContentState({
    this.aboutUs,
    this.privacy,
    this.contactUs,
    this.isLoading = false,
  });

  ContentState copyWith({
    String? aboutUs,
    String? privacy,
    String? contactUs,
    bool? isLoading,
  }) {
    return ContentState(
      aboutUs: aboutUs ?? this.aboutUs,
      privacy: privacy ?? this.privacy,
      contactUs: contactUs ?? this.contactUs,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
