// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'kyc_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$KycEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<String> documentPaths) uploadDocuments,
    required TResult Function(Uint8List? image) captureSelfie,
    required TResult Function() getKycDetails,
    required TResult Function() uploadKycDetails,
    required TResult Function(String previousKycId) uploadRejectedKyc,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<String> documentPaths)? uploadDocuments,
    TResult? Function(Uint8List? image)? captureSelfie,
    TResult? Function()? getKycDetails,
    TResult? Function()? uploadKycDetails,
    TResult? Function(String previousKycId)? uploadRejectedKyc,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<String> documentPaths)? uploadDocuments,
    TResult Function(Uint8List? image)? captureSelfie,
    TResult Function()? getKycDetails,
    TResult Function()? uploadKycDetails,
    TResult Function(String previousKycId)? uploadRejectedKyc,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(UploadDocuments value) uploadDocuments,
    required TResult Function(CaptureSelfie value) captureSelfie,
    required TResult Function(_GetKycDetails value) getKycDetails,
    required TResult Function(_UploadKycDetails value) uploadKycDetails,
    required TResult Function(_UploadRejectedKyc value) uploadRejectedKyc,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(UploadDocuments value)? uploadDocuments,
    TResult? Function(CaptureSelfie value)? captureSelfie,
    TResult? Function(_GetKycDetails value)? getKycDetails,
    TResult? Function(_UploadKycDetails value)? uploadKycDetails,
    TResult? Function(_UploadRejectedKyc value)? uploadRejectedKyc,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(UploadDocuments value)? uploadDocuments,
    TResult Function(CaptureSelfie value)? captureSelfie,
    TResult Function(_GetKycDetails value)? getKycDetails,
    TResult Function(_UploadKycDetails value)? uploadKycDetails,
    TResult Function(_UploadRejectedKyc value)? uploadRejectedKyc,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KycEventCopyWith<$Res> {
  factory $KycEventCopyWith(KycEvent value, $Res Function(KycEvent) then) =
      _$KycEventCopyWithImpl<$Res, KycEvent>;
}

/// @nodoc
class _$KycEventCopyWithImpl<$Res, $Val extends KycEvent>
    implements $KycEventCopyWith<$Res> {
  _$KycEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of KycEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$UploadDocumentsImplCopyWith<$Res> {
  factory _$$UploadDocumentsImplCopyWith(_$UploadDocumentsImpl value,
          $Res Function(_$UploadDocumentsImpl) then) =
      __$$UploadDocumentsImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<String> documentPaths});
}

/// @nodoc
class __$$UploadDocumentsImplCopyWithImpl<$Res>
    extends _$KycEventCopyWithImpl<$Res, _$UploadDocumentsImpl>
    implements _$$UploadDocumentsImplCopyWith<$Res> {
  __$$UploadDocumentsImplCopyWithImpl(
      _$UploadDocumentsImpl _value, $Res Function(_$UploadDocumentsImpl) _then)
      : super(_value, _then);

  /// Create a copy of KycEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? documentPaths = null,
  }) {
    return _then(_$UploadDocumentsImpl(
      null == documentPaths
          ? _value._documentPaths
          : documentPaths // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc

class _$UploadDocumentsImpl implements UploadDocuments {
  const _$UploadDocumentsImpl(final List<String> documentPaths)
      : _documentPaths = documentPaths;

  final List<String> _documentPaths;
  @override
  List<String> get documentPaths {
    if (_documentPaths is EqualUnmodifiableListView) return _documentPaths;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_documentPaths);
  }

  @override
  String toString() {
    return 'KycEvent.uploadDocuments(documentPaths: $documentPaths)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UploadDocumentsImpl &&
            const DeepCollectionEquality()
                .equals(other._documentPaths, _documentPaths));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType, const DeepCollectionEquality().hash(_documentPaths));

  /// Create a copy of KycEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UploadDocumentsImplCopyWith<_$UploadDocumentsImpl> get copyWith =>
      __$$UploadDocumentsImplCopyWithImpl<_$UploadDocumentsImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<String> documentPaths) uploadDocuments,
    required TResult Function(Uint8List? image) captureSelfie,
    required TResult Function() getKycDetails,
    required TResult Function() uploadKycDetails,
    required TResult Function(String previousKycId) uploadRejectedKyc,
  }) {
    return uploadDocuments(documentPaths);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<String> documentPaths)? uploadDocuments,
    TResult? Function(Uint8List? image)? captureSelfie,
    TResult? Function()? getKycDetails,
    TResult? Function()? uploadKycDetails,
    TResult? Function(String previousKycId)? uploadRejectedKyc,
  }) {
    return uploadDocuments?.call(documentPaths);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<String> documentPaths)? uploadDocuments,
    TResult Function(Uint8List? image)? captureSelfie,
    TResult Function()? getKycDetails,
    TResult Function()? uploadKycDetails,
    TResult Function(String previousKycId)? uploadRejectedKyc,
    required TResult orElse(),
  }) {
    if (uploadDocuments != null) {
      return uploadDocuments(documentPaths);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(UploadDocuments value) uploadDocuments,
    required TResult Function(CaptureSelfie value) captureSelfie,
    required TResult Function(_GetKycDetails value) getKycDetails,
    required TResult Function(_UploadKycDetails value) uploadKycDetails,
    required TResult Function(_UploadRejectedKyc value) uploadRejectedKyc,
  }) {
    return uploadDocuments(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(UploadDocuments value)? uploadDocuments,
    TResult? Function(CaptureSelfie value)? captureSelfie,
    TResult? Function(_GetKycDetails value)? getKycDetails,
    TResult? Function(_UploadKycDetails value)? uploadKycDetails,
    TResult? Function(_UploadRejectedKyc value)? uploadRejectedKyc,
  }) {
    return uploadDocuments?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(UploadDocuments value)? uploadDocuments,
    TResult Function(CaptureSelfie value)? captureSelfie,
    TResult Function(_GetKycDetails value)? getKycDetails,
    TResult Function(_UploadKycDetails value)? uploadKycDetails,
    TResult Function(_UploadRejectedKyc value)? uploadRejectedKyc,
    required TResult orElse(),
  }) {
    if (uploadDocuments != null) {
      return uploadDocuments(this);
    }
    return orElse();
  }
}

abstract class UploadDocuments implements KycEvent {
  const factory UploadDocuments(final List<String> documentPaths) =
      _$UploadDocumentsImpl;

  List<String> get documentPaths;

  /// Create a copy of KycEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UploadDocumentsImplCopyWith<_$UploadDocumentsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$CaptureSelfieImplCopyWith<$Res> {
  factory _$$CaptureSelfieImplCopyWith(
          _$CaptureSelfieImpl value, $Res Function(_$CaptureSelfieImpl) then) =
      __$$CaptureSelfieImplCopyWithImpl<$Res>;
  @useResult
  $Res call({Uint8List? image});
}

/// @nodoc
class __$$CaptureSelfieImplCopyWithImpl<$Res>
    extends _$KycEventCopyWithImpl<$Res, _$CaptureSelfieImpl>
    implements _$$CaptureSelfieImplCopyWith<$Res> {
  __$$CaptureSelfieImplCopyWithImpl(
      _$CaptureSelfieImpl _value, $Res Function(_$CaptureSelfieImpl) _then)
      : super(_value, _then);

  /// Create a copy of KycEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? image = freezed,
  }) {
    return _then(_$CaptureSelfieImpl(
      freezed == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as Uint8List?,
    ));
  }
}

/// @nodoc

class _$CaptureSelfieImpl implements CaptureSelfie {
  const _$CaptureSelfieImpl(this.image);

  @override
  final Uint8List? image;

  @override
  String toString() {
    return 'KycEvent.captureSelfie(image: $image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CaptureSelfieImpl &&
            const DeepCollectionEquality().equals(other.image, image));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(image));

  /// Create a copy of KycEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CaptureSelfieImplCopyWith<_$CaptureSelfieImpl> get copyWith =>
      __$$CaptureSelfieImplCopyWithImpl<_$CaptureSelfieImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<String> documentPaths) uploadDocuments,
    required TResult Function(Uint8List? image) captureSelfie,
    required TResult Function() getKycDetails,
    required TResult Function() uploadKycDetails,
    required TResult Function(String previousKycId) uploadRejectedKyc,
  }) {
    return captureSelfie(image);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<String> documentPaths)? uploadDocuments,
    TResult? Function(Uint8List? image)? captureSelfie,
    TResult? Function()? getKycDetails,
    TResult? Function()? uploadKycDetails,
    TResult? Function(String previousKycId)? uploadRejectedKyc,
  }) {
    return captureSelfie?.call(image);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<String> documentPaths)? uploadDocuments,
    TResult Function(Uint8List? image)? captureSelfie,
    TResult Function()? getKycDetails,
    TResult Function()? uploadKycDetails,
    TResult Function(String previousKycId)? uploadRejectedKyc,
    required TResult orElse(),
  }) {
    if (captureSelfie != null) {
      return captureSelfie(image);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(UploadDocuments value) uploadDocuments,
    required TResult Function(CaptureSelfie value) captureSelfie,
    required TResult Function(_GetKycDetails value) getKycDetails,
    required TResult Function(_UploadKycDetails value) uploadKycDetails,
    required TResult Function(_UploadRejectedKyc value) uploadRejectedKyc,
  }) {
    return captureSelfie(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(UploadDocuments value)? uploadDocuments,
    TResult? Function(CaptureSelfie value)? captureSelfie,
    TResult? Function(_GetKycDetails value)? getKycDetails,
    TResult? Function(_UploadKycDetails value)? uploadKycDetails,
    TResult? Function(_UploadRejectedKyc value)? uploadRejectedKyc,
  }) {
    return captureSelfie?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(UploadDocuments value)? uploadDocuments,
    TResult Function(CaptureSelfie value)? captureSelfie,
    TResult Function(_GetKycDetails value)? getKycDetails,
    TResult Function(_UploadKycDetails value)? uploadKycDetails,
    TResult Function(_UploadRejectedKyc value)? uploadRejectedKyc,
    required TResult orElse(),
  }) {
    if (captureSelfie != null) {
      return captureSelfie(this);
    }
    return orElse();
  }
}

abstract class CaptureSelfie implements KycEvent {
  const factory CaptureSelfie(final Uint8List? image) = _$CaptureSelfieImpl;

  Uint8List? get image;

  /// Create a copy of KycEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CaptureSelfieImplCopyWith<_$CaptureSelfieImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$GetKycDetailsImplCopyWith<$Res> {
  factory _$$GetKycDetailsImplCopyWith(
          _$GetKycDetailsImpl value, $Res Function(_$GetKycDetailsImpl) then) =
      __$$GetKycDetailsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GetKycDetailsImplCopyWithImpl<$Res>
    extends _$KycEventCopyWithImpl<$Res, _$GetKycDetailsImpl>
    implements _$$GetKycDetailsImplCopyWith<$Res> {
  __$$GetKycDetailsImplCopyWithImpl(
      _$GetKycDetailsImpl _value, $Res Function(_$GetKycDetailsImpl) _then)
      : super(_value, _then);

  /// Create a copy of KycEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GetKycDetailsImpl implements _GetKycDetails {
  const _$GetKycDetailsImpl();

  @override
  String toString() {
    return 'KycEvent.getKycDetails()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$GetKycDetailsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<String> documentPaths) uploadDocuments,
    required TResult Function(Uint8List? image) captureSelfie,
    required TResult Function() getKycDetails,
    required TResult Function() uploadKycDetails,
    required TResult Function(String previousKycId) uploadRejectedKyc,
  }) {
    return getKycDetails();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<String> documentPaths)? uploadDocuments,
    TResult? Function(Uint8List? image)? captureSelfie,
    TResult? Function()? getKycDetails,
    TResult? Function()? uploadKycDetails,
    TResult? Function(String previousKycId)? uploadRejectedKyc,
  }) {
    return getKycDetails?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<String> documentPaths)? uploadDocuments,
    TResult Function(Uint8List? image)? captureSelfie,
    TResult Function()? getKycDetails,
    TResult Function()? uploadKycDetails,
    TResult Function(String previousKycId)? uploadRejectedKyc,
    required TResult orElse(),
  }) {
    if (getKycDetails != null) {
      return getKycDetails();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(UploadDocuments value) uploadDocuments,
    required TResult Function(CaptureSelfie value) captureSelfie,
    required TResult Function(_GetKycDetails value) getKycDetails,
    required TResult Function(_UploadKycDetails value) uploadKycDetails,
    required TResult Function(_UploadRejectedKyc value) uploadRejectedKyc,
  }) {
    return getKycDetails(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(UploadDocuments value)? uploadDocuments,
    TResult? Function(CaptureSelfie value)? captureSelfie,
    TResult? Function(_GetKycDetails value)? getKycDetails,
    TResult? Function(_UploadKycDetails value)? uploadKycDetails,
    TResult? Function(_UploadRejectedKyc value)? uploadRejectedKyc,
  }) {
    return getKycDetails?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(UploadDocuments value)? uploadDocuments,
    TResult Function(CaptureSelfie value)? captureSelfie,
    TResult Function(_GetKycDetails value)? getKycDetails,
    TResult Function(_UploadKycDetails value)? uploadKycDetails,
    TResult Function(_UploadRejectedKyc value)? uploadRejectedKyc,
    required TResult orElse(),
  }) {
    if (getKycDetails != null) {
      return getKycDetails(this);
    }
    return orElse();
  }
}

abstract class _GetKycDetails implements KycEvent {
  const factory _GetKycDetails() = _$GetKycDetailsImpl;
}

/// @nodoc
abstract class _$$UploadKycDetailsImplCopyWith<$Res> {
  factory _$$UploadKycDetailsImplCopyWith(_$UploadKycDetailsImpl value,
          $Res Function(_$UploadKycDetailsImpl) then) =
      __$$UploadKycDetailsImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$UploadKycDetailsImplCopyWithImpl<$Res>
    extends _$KycEventCopyWithImpl<$Res, _$UploadKycDetailsImpl>
    implements _$$UploadKycDetailsImplCopyWith<$Res> {
  __$$UploadKycDetailsImplCopyWithImpl(_$UploadKycDetailsImpl _value,
      $Res Function(_$UploadKycDetailsImpl) _then)
      : super(_value, _then);

  /// Create a copy of KycEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$UploadKycDetailsImpl implements _UploadKycDetails {
  const _$UploadKycDetailsImpl();

  @override
  String toString() {
    return 'KycEvent.uploadKycDetails()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$UploadKycDetailsImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<String> documentPaths) uploadDocuments,
    required TResult Function(Uint8List? image) captureSelfie,
    required TResult Function() getKycDetails,
    required TResult Function() uploadKycDetails,
    required TResult Function(String previousKycId) uploadRejectedKyc,
  }) {
    return uploadKycDetails();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<String> documentPaths)? uploadDocuments,
    TResult? Function(Uint8List? image)? captureSelfie,
    TResult? Function()? getKycDetails,
    TResult? Function()? uploadKycDetails,
    TResult? Function(String previousKycId)? uploadRejectedKyc,
  }) {
    return uploadKycDetails?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<String> documentPaths)? uploadDocuments,
    TResult Function(Uint8List? image)? captureSelfie,
    TResult Function()? getKycDetails,
    TResult Function()? uploadKycDetails,
    TResult Function(String previousKycId)? uploadRejectedKyc,
    required TResult orElse(),
  }) {
    if (uploadKycDetails != null) {
      return uploadKycDetails();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(UploadDocuments value) uploadDocuments,
    required TResult Function(CaptureSelfie value) captureSelfie,
    required TResult Function(_GetKycDetails value) getKycDetails,
    required TResult Function(_UploadKycDetails value) uploadKycDetails,
    required TResult Function(_UploadRejectedKyc value) uploadRejectedKyc,
  }) {
    return uploadKycDetails(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(UploadDocuments value)? uploadDocuments,
    TResult? Function(CaptureSelfie value)? captureSelfie,
    TResult? Function(_GetKycDetails value)? getKycDetails,
    TResult? Function(_UploadKycDetails value)? uploadKycDetails,
    TResult? Function(_UploadRejectedKyc value)? uploadRejectedKyc,
  }) {
    return uploadKycDetails?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(UploadDocuments value)? uploadDocuments,
    TResult Function(CaptureSelfie value)? captureSelfie,
    TResult Function(_GetKycDetails value)? getKycDetails,
    TResult Function(_UploadKycDetails value)? uploadKycDetails,
    TResult Function(_UploadRejectedKyc value)? uploadRejectedKyc,
    required TResult orElse(),
  }) {
    if (uploadKycDetails != null) {
      return uploadKycDetails(this);
    }
    return orElse();
  }
}

abstract class _UploadKycDetails implements KycEvent {
  const factory _UploadKycDetails() = _$UploadKycDetailsImpl;
}

/// @nodoc
abstract class _$$UploadRejectedKycImplCopyWith<$Res> {
  factory _$$UploadRejectedKycImplCopyWith(_$UploadRejectedKycImpl value,
          $Res Function(_$UploadRejectedKycImpl) then) =
      __$$UploadRejectedKycImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String previousKycId});
}

/// @nodoc
class __$$UploadRejectedKycImplCopyWithImpl<$Res>
    extends _$KycEventCopyWithImpl<$Res, _$UploadRejectedKycImpl>
    implements _$$UploadRejectedKycImplCopyWith<$Res> {
  __$$UploadRejectedKycImplCopyWithImpl(_$UploadRejectedKycImpl _value,
      $Res Function(_$UploadRejectedKycImpl) _then)
      : super(_value, _then);

  /// Create a copy of KycEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? previousKycId = null,
  }) {
    return _then(_$UploadRejectedKycImpl(
      previousKycId: null == previousKycId
          ? _value.previousKycId
          : previousKycId // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$UploadRejectedKycImpl implements _UploadRejectedKyc {
  const _$UploadRejectedKycImpl({required this.previousKycId});

  @override
  final String previousKycId;

  @override
  String toString() {
    return 'KycEvent.uploadRejectedKyc(previousKycId: $previousKycId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UploadRejectedKycImpl &&
            (identical(other.previousKycId, previousKycId) ||
                other.previousKycId == previousKycId));
  }

  @override
  int get hashCode => Object.hash(runtimeType, previousKycId);

  /// Create a copy of KycEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UploadRejectedKycImplCopyWith<_$UploadRejectedKycImpl> get copyWith =>
      __$$UploadRejectedKycImplCopyWithImpl<_$UploadRejectedKycImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function(List<String> documentPaths) uploadDocuments,
    required TResult Function(Uint8List? image) captureSelfie,
    required TResult Function() getKycDetails,
    required TResult Function() uploadKycDetails,
    required TResult Function(String previousKycId) uploadRejectedKyc,
  }) {
    return uploadRejectedKyc(previousKycId);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function(List<String> documentPaths)? uploadDocuments,
    TResult? Function(Uint8List? image)? captureSelfie,
    TResult? Function()? getKycDetails,
    TResult? Function()? uploadKycDetails,
    TResult? Function(String previousKycId)? uploadRejectedKyc,
  }) {
    return uploadRejectedKyc?.call(previousKycId);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function(List<String> documentPaths)? uploadDocuments,
    TResult Function(Uint8List? image)? captureSelfie,
    TResult Function()? getKycDetails,
    TResult Function()? uploadKycDetails,
    TResult Function(String previousKycId)? uploadRejectedKyc,
    required TResult orElse(),
  }) {
    if (uploadRejectedKyc != null) {
      return uploadRejectedKyc(previousKycId);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(UploadDocuments value) uploadDocuments,
    required TResult Function(CaptureSelfie value) captureSelfie,
    required TResult Function(_GetKycDetails value) getKycDetails,
    required TResult Function(_UploadKycDetails value) uploadKycDetails,
    required TResult Function(_UploadRejectedKyc value) uploadRejectedKyc,
  }) {
    return uploadRejectedKyc(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(UploadDocuments value)? uploadDocuments,
    TResult? Function(CaptureSelfie value)? captureSelfie,
    TResult? Function(_GetKycDetails value)? getKycDetails,
    TResult? Function(_UploadKycDetails value)? uploadKycDetails,
    TResult? Function(_UploadRejectedKyc value)? uploadRejectedKyc,
  }) {
    return uploadRejectedKyc?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(UploadDocuments value)? uploadDocuments,
    TResult Function(CaptureSelfie value)? captureSelfie,
    TResult Function(_GetKycDetails value)? getKycDetails,
    TResult Function(_UploadKycDetails value)? uploadKycDetails,
    TResult Function(_UploadRejectedKyc value)? uploadRejectedKyc,
    required TResult orElse(),
  }) {
    if (uploadRejectedKyc != null) {
      return uploadRejectedKyc(this);
    }
    return orElse();
  }
}

abstract class _UploadRejectedKyc implements KycEvent {
  const factory _UploadRejectedKyc({required final String previousKycId}) =
      _$UploadRejectedKycImpl;

  String get previousKycId;

  /// Create a copy of KycEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UploadRejectedKycImplCopyWith<_$UploadRejectedKycImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$KycState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            List<String> documentPaths, File? selfieImage, KycModel? kycData)
        loaded,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            List<String> documentPaths, File? selfieImage, KycModel? kycData)?
        loaded,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
            List<String> documentPaths, File? selfieImage, KycModel? kycData)?
        loaded,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(KycInitial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(KycLoaded value) loaded,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(KycInitial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(KycLoaded value)? loaded,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(KycInitial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(KycLoaded value)? loaded,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $KycStateCopyWith<$Res> {
  factory $KycStateCopyWith(KycState value, $Res Function(KycState) then) =
      _$KycStateCopyWithImpl<$Res, KycState>;
}

/// @nodoc
class _$KycStateCopyWithImpl<$Res, $Val extends KycState>
    implements $KycStateCopyWith<$Res> {
  _$KycStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of KycState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$KycInitialImplCopyWith<$Res> {
  factory _$$KycInitialImplCopyWith(
          _$KycInitialImpl value, $Res Function(_$KycInitialImpl) then) =
      __$$KycInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$KycInitialImplCopyWithImpl<$Res>
    extends _$KycStateCopyWithImpl<$Res, _$KycInitialImpl>
    implements _$$KycInitialImplCopyWith<$Res> {
  __$$KycInitialImplCopyWithImpl(
      _$KycInitialImpl _value, $Res Function(_$KycInitialImpl) _then)
      : super(_value, _then);

  /// Create a copy of KycState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$KycInitialImpl implements KycInitial {
  const _$KycInitialImpl();

  @override
  String toString() {
    return 'KycState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$KycInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            List<String> documentPaths, File? selfieImage, KycModel? kycData)
        loaded,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            List<String> documentPaths, File? selfieImage, KycModel? kycData)?
        loaded,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
            List<String> documentPaths, File? selfieImage, KycModel? kycData)?
        loaded,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(KycInitial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(KycLoaded value) loaded,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(KycInitial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(KycLoaded value)? loaded,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(KycInitial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(KycLoaded value)? loaded,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class KycInitial implements KycState {
  const factory KycInitial() = _$KycInitialImpl;
}

/// @nodoc
abstract class _$$LoadingImplCopyWith<$Res> {
  factory _$$LoadingImplCopyWith(
          _$LoadingImpl value, $Res Function(_$LoadingImpl) then) =
      __$$LoadingImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadingImplCopyWithImpl<$Res>
    extends _$KycStateCopyWithImpl<$Res, _$LoadingImpl>
    implements _$$LoadingImplCopyWith<$Res> {
  __$$LoadingImplCopyWithImpl(
      _$LoadingImpl _value, $Res Function(_$LoadingImpl) _then)
      : super(_value, _then);

  /// Create a copy of KycState
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$LoadingImpl implements Loading {
  const _$LoadingImpl();

  @override
  String toString() {
    return 'KycState.loading()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LoadingImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            List<String> documentPaths, File? selfieImage, KycModel? kycData)
        loaded,
  }) {
    return loading();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            List<String> documentPaths, File? selfieImage, KycModel? kycData)?
        loaded,
  }) {
    return loading?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
            List<String> documentPaths, File? selfieImage, KycModel? kycData)?
        loaded,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(KycInitial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(KycLoaded value) loaded,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(KycInitial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(KycLoaded value)? loaded,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(KycInitial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(KycLoaded value)? loaded,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class Loading implements KycState {
  const factory Loading() = _$LoadingImpl;
}

/// @nodoc
abstract class _$$KycLoadedImplCopyWith<$Res> {
  factory _$$KycLoadedImplCopyWith(
          _$KycLoadedImpl value, $Res Function(_$KycLoadedImpl) then) =
      __$$KycLoadedImplCopyWithImpl<$Res>;
  @useResult
  $Res call({List<String> documentPaths, File? selfieImage, KycModel? kycData});
}

/// @nodoc
class __$$KycLoadedImplCopyWithImpl<$Res>
    extends _$KycStateCopyWithImpl<$Res, _$KycLoadedImpl>
    implements _$$KycLoadedImplCopyWith<$Res> {
  __$$KycLoadedImplCopyWithImpl(
      _$KycLoadedImpl _value, $Res Function(_$KycLoadedImpl) _then)
      : super(_value, _then);

  /// Create a copy of KycState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? documentPaths = null,
    Object? selfieImage = freezed,
    Object? kycData = freezed,
  }) {
    return _then(_$KycLoadedImpl(
      documentPaths: null == documentPaths
          ? _value._documentPaths
          : documentPaths // ignore: cast_nullable_to_non_nullable
              as List<String>,
      selfieImage: freezed == selfieImage
          ? _value.selfieImage
          : selfieImage // ignore: cast_nullable_to_non_nullable
              as File?,
      kycData: freezed == kycData
          ? _value.kycData
          : kycData // ignore: cast_nullable_to_non_nullable
              as KycModel?,
    ));
  }
}

/// @nodoc

class _$KycLoadedImpl implements KycLoaded {
  const _$KycLoadedImpl(
      {final List<String> documentPaths = const [],
      this.selfieImage,
      this.kycData})
      : _documentPaths = documentPaths;

  final List<String> _documentPaths;
  @override
  @JsonKey()
  List<String> get documentPaths {
    if (_documentPaths is EqualUnmodifiableListView) return _documentPaths;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_documentPaths);
  }

  @override
  final File? selfieImage;
  @override
  final KycModel? kycData;

  @override
  String toString() {
    return 'KycState.loaded(documentPaths: $documentPaths, selfieImage: $selfieImage, kycData: $kycData)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$KycLoadedImpl &&
            const DeepCollectionEquality()
                .equals(other._documentPaths, _documentPaths) &&
            (identical(other.selfieImage, selfieImage) ||
                other.selfieImage == selfieImage) &&
            (identical(other.kycData, kycData) || other.kycData == kycData));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_documentPaths),
      selfieImage,
      kycData);

  /// Create a copy of KycState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$KycLoadedImplCopyWith<_$KycLoadedImpl> get copyWith =>
      __$$KycLoadedImplCopyWithImpl<_$KycLoadedImpl>(this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function() loading,
    required TResult Function(
            List<String> documentPaths, File? selfieImage, KycModel? kycData)
        loaded,
  }) {
    return loaded(documentPaths, selfieImage, kycData);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function()? loading,
    TResult? Function(
            List<String> documentPaths, File? selfieImage, KycModel? kycData)?
        loaded,
  }) {
    return loaded?.call(documentPaths, selfieImage, kycData);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function()? loading,
    TResult Function(
            List<String> documentPaths, File? selfieImage, KycModel? kycData)?
        loaded,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(documentPaths, selfieImage, kycData);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(KycInitial value) initial,
    required TResult Function(Loading value) loading,
    required TResult Function(KycLoaded value) loaded,
  }) {
    return loaded(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(KycInitial value)? initial,
    TResult? Function(Loading value)? loading,
    TResult? Function(KycLoaded value)? loaded,
  }) {
    return loaded?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(KycInitial value)? initial,
    TResult Function(Loading value)? loading,
    TResult Function(KycLoaded value)? loaded,
    required TResult orElse(),
  }) {
    if (loaded != null) {
      return loaded(this);
    }
    return orElse();
  }
}

abstract class KycLoaded implements KycState {
  const factory KycLoaded(
      {final List<String> documentPaths,
      final File? selfieImage,
      final KycModel? kycData}) = _$KycLoadedImpl;

  List<String> get documentPaths;
  File? get selfieImage;
  KycModel? get kycData;

  /// Create a copy of KycState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$KycLoadedImplCopyWith<_$KycLoadedImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
