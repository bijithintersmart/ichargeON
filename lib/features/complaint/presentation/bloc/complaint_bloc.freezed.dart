// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'complaint_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ComplaintEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getComplaint,
    required TResult Function(String title, String description,
            String issueType, File? attachment)
        submitComplaint,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getComplaint,
    TResult? Function(String title, String description, String issueType,
            File? attachment)?
        submitComplaint,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getComplaint,
    TResult Function(String title, String description, String issueType,
            File? attachment)?
        submitComplaint,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetComplaint value) getComplaint,
    required TResult Function(_SubmitComplaint value) submitComplaint,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetComplaint value)? getComplaint,
    TResult? Function(_SubmitComplaint value)? submitComplaint,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetComplaint value)? getComplaint,
    TResult Function(_SubmitComplaint value)? submitComplaint,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ComplaintEventCopyWith<$Res> {
  factory $ComplaintEventCopyWith(
          ComplaintEvent value, $Res Function(ComplaintEvent) then) =
      _$ComplaintEventCopyWithImpl<$Res, ComplaintEvent>;
}

/// @nodoc
class _$ComplaintEventCopyWithImpl<$Res, $Val extends ComplaintEvent>
    implements $ComplaintEventCopyWith<$Res> {
  _$ComplaintEventCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ComplaintEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc
abstract class _$$GetComplaintImplCopyWith<$Res> {
  factory _$$GetComplaintImplCopyWith(
          _$GetComplaintImpl value, $Res Function(_$GetComplaintImpl) then) =
      __$$GetComplaintImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$GetComplaintImplCopyWithImpl<$Res>
    extends _$ComplaintEventCopyWithImpl<$Res, _$GetComplaintImpl>
    implements _$$GetComplaintImplCopyWith<$Res> {
  __$$GetComplaintImplCopyWithImpl(
      _$GetComplaintImpl _value, $Res Function(_$GetComplaintImpl) _then)
      : super(_value, _then);

  /// Create a copy of ComplaintEvent
  /// with the given fields replaced by the non-null parameter values.
}

/// @nodoc

class _$GetComplaintImpl implements _GetComplaint {
  const _$GetComplaintImpl();

  @override
  String toString() {
    return 'ComplaintEvent.getComplaint()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$GetComplaintImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getComplaint,
    required TResult Function(String title, String description,
            String issueType, File? attachment)
        submitComplaint,
  }) {
    return getComplaint();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getComplaint,
    TResult? Function(String title, String description, String issueType,
            File? attachment)?
        submitComplaint,
  }) {
    return getComplaint?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getComplaint,
    TResult Function(String title, String description, String issueType,
            File? attachment)?
        submitComplaint,
    required TResult orElse(),
  }) {
    if (getComplaint != null) {
      return getComplaint();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetComplaint value) getComplaint,
    required TResult Function(_SubmitComplaint value) submitComplaint,
  }) {
    return getComplaint(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetComplaint value)? getComplaint,
    TResult? Function(_SubmitComplaint value)? submitComplaint,
  }) {
    return getComplaint?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetComplaint value)? getComplaint,
    TResult Function(_SubmitComplaint value)? submitComplaint,
    required TResult orElse(),
  }) {
    if (getComplaint != null) {
      return getComplaint(this);
    }
    return orElse();
  }
}

abstract class _GetComplaint implements ComplaintEvent {
  const factory _GetComplaint() = _$GetComplaintImpl;
}

/// @nodoc
abstract class _$$SubmitComplaintImplCopyWith<$Res> {
  factory _$$SubmitComplaintImplCopyWith(_$SubmitComplaintImpl value,
          $Res Function(_$SubmitComplaintImpl) then) =
      __$$SubmitComplaintImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {String title, String description, String issueType, File? attachment});
}

/// @nodoc
class __$$SubmitComplaintImplCopyWithImpl<$Res>
    extends _$ComplaintEventCopyWithImpl<$Res, _$SubmitComplaintImpl>
    implements _$$SubmitComplaintImplCopyWith<$Res> {
  __$$SubmitComplaintImplCopyWithImpl(
      _$SubmitComplaintImpl _value, $Res Function(_$SubmitComplaintImpl) _then)
      : super(_value, _then);

  /// Create a copy of ComplaintEvent
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? description = null,
    Object? issueType = null,
    Object? attachment = freezed,
  }) {
    return _then(_$SubmitComplaintImpl(
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      issueType: null == issueType
          ? _value.issueType
          : issueType // ignore: cast_nullable_to_non_nullable
              as String,
      attachment: freezed == attachment
          ? _value.attachment
          : attachment // ignore: cast_nullable_to_non_nullable
              as File?,
    ));
  }
}

/// @nodoc

class _$SubmitComplaintImpl implements _SubmitComplaint {
  const _$SubmitComplaintImpl(
      {required this.title,
      required this.description,
      required this.issueType,
      this.attachment});

  @override
  final String title;
  @override
  final String description;
  @override
  final String issueType;
  @override
  final File? attachment;

  @override
  String toString() {
    return 'ComplaintEvent.submitComplaint(title: $title, description: $description, issueType: $issueType, attachment: $attachment)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SubmitComplaintImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.issueType, issueType) ||
                other.issueType == issueType) &&
            (identical(other.attachment, attachment) ||
                other.attachment == attachment));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, title, description, issueType, attachment);

  /// Create a copy of ComplaintEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SubmitComplaintImplCopyWith<_$SubmitComplaintImpl> get copyWith =>
      __$$SubmitComplaintImplCopyWithImpl<_$SubmitComplaintImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() getComplaint,
    required TResult Function(String title, String description,
            String issueType, File? attachment)
        submitComplaint,
  }) {
    return submitComplaint(title, description, issueType, attachment);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? getComplaint,
    TResult? Function(String title, String description, String issueType,
            File? attachment)?
        submitComplaint,
  }) {
    return submitComplaint?.call(title, description, issueType, attachment);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? getComplaint,
    TResult Function(String title, String description, String issueType,
            File? attachment)?
        submitComplaint,
    required TResult orElse(),
  }) {
    if (submitComplaint != null) {
      return submitComplaint(title, description, issueType, attachment);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(_GetComplaint value) getComplaint,
    required TResult Function(_SubmitComplaint value) submitComplaint,
  }) {
    return submitComplaint(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(_GetComplaint value)? getComplaint,
    TResult? Function(_SubmitComplaint value)? submitComplaint,
  }) {
    return submitComplaint?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(_GetComplaint value)? getComplaint,
    TResult Function(_SubmitComplaint value)? submitComplaint,
    required TResult orElse(),
  }) {
    if (submitComplaint != null) {
      return submitComplaint(this);
    }
    return orElse();
  }
}

abstract class _SubmitComplaint implements ComplaintEvent {
  const factory _SubmitComplaint(
      {required final String title,
      required final String description,
      required final String issueType,
      final File? attachment}) = _$SubmitComplaintImpl;

  String get title;
  String get description;
  String get issueType;
  File? get attachment;

  /// Create a copy of ComplaintEvent
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SubmitComplaintImplCopyWith<_$SubmitComplaintImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
mixin _$ComplaintState {
  bool get isLoading => throw _privateConstructorUsedError;
  ComplaintModel? get complaint => throw _privateConstructorUsedError;
  String? get error => throw _privateConstructorUsedError;

  /// Create a copy of ComplaintState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ComplaintStateCopyWith<ComplaintState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ComplaintStateCopyWith<$Res> {
  factory $ComplaintStateCopyWith(
          ComplaintState value, $Res Function(ComplaintState) then) =
      _$ComplaintStateCopyWithImpl<$Res, ComplaintState>;
  @useResult
  $Res call({bool isLoading, ComplaintModel? complaint, String? error});
}

/// @nodoc
class _$ComplaintStateCopyWithImpl<$Res, $Val extends ComplaintState>
    implements $ComplaintStateCopyWith<$Res> {
  _$ComplaintStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ComplaintState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? complaint = freezed,
    Object? error = freezed,
  }) {
    return _then(_value.copyWith(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      complaint: freezed == complaint
          ? _value.complaint
          : complaint // ignore: cast_nullable_to_non_nullable
              as ComplaintModel?,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ComplaintStateImplCopyWith<$Res>
    implements $ComplaintStateCopyWith<$Res> {
  factory _$$ComplaintStateImplCopyWith(_$ComplaintStateImpl value,
          $Res Function(_$ComplaintStateImpl) then) =
      __$$ComplaintStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool isLoading, ComplaintModel? complaint, String? error});
}

/// @nodoc
class __$$ComplaintStateImplCopyWithImpl<$Res>
    extends _$ComplaintStateCopyWithImpl<$Res, _$ComplaintStateImpl>
    implements _$$ComplaintStateImplCopyWith<$Res> {
  __$$ComplaintStateImplCopyWithImpl(
      _$ComplaintStateImpl _value, $Res Function(_$ComplaintStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ComplaintState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
    Object? complaint = freezed,
    Object? error = freezed,
  }) {
    return _then(_$ComplaintStateImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      complaint: freezed == complaint
          ? _value.complaint
          : complaint // ignore: cast_nullable_to_non_nullable
              as ComplaintModel?,
      error: freezed == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ComplaintStateImpl implements _ComplaintState {
  const _$ComplaintStateImpl(
      {this.isLoading = true, this.complaint, this.error});

  @override
  @JsonKey()
  final bool isLoading;
  @override
  final ComplaintModel? complaint;
  @override
  final String? error;

  @override
  String toString() {
    return 'ComplaintState(isLoading: $isLoading, complaint: $complaint, error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ComplaintStateImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.complaint, complaint) ||
                other.complaint == complaint) &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isLoading, complaint, error);

  /// Create a copy of ComplaintState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ComplaintStateImplCopyWith<_$ComplaintStateImpl> get copyWith =>
      __$$ComplaintStateImplCopyWithImpl<_$ComplaintStateImpl>(
          this, _$identity);
}

abstract class _ComplaintState implements ComplaintState {
  const factory _ComplaintState(
      {final bool isLoading,
      final ComplaintModel? complaint,
      final String? error}) = _$ComplaintStateImpl;

  @override
  bool get isLoading;
  @override
  ComplaintModel? get complaint;
  @override
  String? get error;

  /// Create a copy of ComplaintState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ComplaintStateImplCopyWith<_$ComplaintStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
