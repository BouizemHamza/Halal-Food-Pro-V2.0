// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_ingredients_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$uploadIngredientsHash() => r'df6bd5bc23d70d87ccfddcaf3b952ac3d5da7c06';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

/// See also [uploadIngredients].
@ProviderFor(uploadIngredients)
const uploadIngredientsProvider = UploadIngredientsFamily();

/// See also [uploadIngredients].
class UploadIngredientsFamily extends Family<AsyncValue<String?>> {
  /// See also [uploadIngredients].
  const UploadIngredientsFamily();

  /// See also [uploadIngredients].
  UploadIngredientsProvider call(
    String barcode,
    String lang,
    File image,
    dynamic productName,
  ) {
    return UploadIngredientsProvider(
      barcode,
      lang,
      image,
      productName,
    );
  }

  @override
  UploadIngredientsProvider getProviderOverride(
    covariant UploadIngredientsProvider provider,
  ) {
    return call(
      provider.barcode,
      provider.lang,
      provider.image,
      provider.productName,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'uploadIngredientsProvider';
}

/// See also [uploadIngredients].
class UploadIngredientsProvider extends AutoDisposeFutureProvider<String?> {
  /// See also [uploadIngredients].
  UploadIngredientsProvider(
    String barcode,
    String lang,
    File image,
    dynamic productName,
  ) : this._internal(
          (ref) => uploadIngredients(
            ref as UploadIngredientsRef,
            barcode,
            lang,
            image,
            productName,
          ),
          from: uploadIngredientsProvider,
          name: r'uploadIngredientsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$uploadIngredientsHash,
          dependencies: UploadIngredientsFamily._dependencies,
          allTransitiveDependencies:
              UploadIngredientsFamily._allTransitiveDependencies,
          barcode: barcode,
          lang: lang,
          image: image,
          productName: productName,
        );

  UploadIngredientsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.barcode,
    required this.lang,
    required this.image,
    required this.productName,
  }) : super.internal();

  final String barcode;
  final String lang;
  final File image;
  final dynamic productName;

  @override
  Override overrideWith(
    FutureOr<String?> Function(UploadIngredientsRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: UploadIngredientsProvider._internal(
        (ref) => create(ref as UploadIngredientsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        barcode: barcode,
        lang: lang,
        image: image,
        productName: productName,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<String?> createElement() {
    return _UploadIngredientsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is UploadIngredientsProvider &&
        other.barcode == barcode &&
        other.lang == lang &&
        other.image == image &&
        other.productName == productName;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, barcode.hashCode);
    hash = _SystemHash.combine(hash, lang.hashCode);
    hash = _SystemHash.combine(hash, image.hashCode);
    hash = _SystemHash.combine(hash, productName.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin UploadIngredientsRef on AutoDisposeFutureProviderRef<String?> {
  /// The parameter `barcode` of this provider.
  String get barcode;

  /// The parameter `lang` of this provider.
  String get lang;

  /// The parameter `image` of this provider.
  File get image;

  /// The parameter `productName` of this provider.
  dynamic get productName;
}

class _UploadIngredientsProviderElement
    extends AutoDisposeFutureProviderElement<String?>
    with UploadIngredientsRef {
  _UploadIngredientsProviderElement(super.provider);

  @override
  String get barcode => (origin as UploadIngredientsProvider).barcode;
  @override
  String get lang => (origin as UploadIngredientsProvider).lang;
  @override
  File get image => (origin as UploadIngredientsProvider).image;
  @override
  dynamic get productName => (origin as UploadIngredientsProvider).productName;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
