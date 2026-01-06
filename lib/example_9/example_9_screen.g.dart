// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'example_9_screen.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(name)
final nameProvider = NameProvider._();

final class NameProvider extends $FunctionalProvider<String, String, String>
    with $Provider<String> {
  NameProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'nameProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$nameHash();

  @$internal
  @override
  $ProviderElement<String> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String create(Ref ref) {
    return name(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$nameHash() => r'3e9431edb50fbaedf048ba58db24df03043ed9bf';
