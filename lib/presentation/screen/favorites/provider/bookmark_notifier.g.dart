// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bookmark_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(BookmarkNotifier)
const bookmarkProvider = BookmarkNotifierProvider._();

final class BookmarkNotifierProvider
    extends $NotifierProvider<BookmarkNotifier, BookmarkState> {
  const BookmarkNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'bookmarkProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$bookmarkNotifierHash();

  @$internal
  @override
  BookmarkNotifier create() => BookmarkNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BookmarkState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BookmarkState>(value),
    );
  }
}

String _$bookmarkNotifierHash() => r'304071c4ffb4f34c4cf0a1adbf8deeffd3cb550c';

abstract class _$BookmarkNotifier extends $Notifier<BookmarkState> {
  BookmarkState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<BookmarkState, BookmarkState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<BookmarkState, BookmarkState>,
              BookmarkState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
