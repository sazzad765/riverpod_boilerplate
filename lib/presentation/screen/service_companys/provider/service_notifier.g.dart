// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'service_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ServiceNotifier)
const serviceProvider = ServiceNotifierProvider._();

final class ServiceNotifierProvider
    extends $NotifierProvider<ServiceNotifier, ServiceState> {
  const ServiceNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'serviceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$serviceNotifierHash();

  @$internal
  @override
  ServiceNotifier create() => ServiceNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ServiceState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ServiceState>(value),
    );
  }
}

String _$serviceNotifierHash() => r'2f42e72ea7f5e4739fc8e856f660716c95f89102';

abstract class _$ServiceNotifier extends $Notifier<ServiceState> {
  ServiceState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<ServiceState, ServiceState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ServiceState, ServiceState>,
              ServiceState,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
