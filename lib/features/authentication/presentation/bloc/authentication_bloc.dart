import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:go_router/go_router.dart';
import 'package:ichargeon/core/router/go_route.dart';
import 'package:ichargeon/core/utils/app_utils/functions.dart';
import 'package:ichargeon/core/utils/services/location_services.dart';
import 'package:ichargeon/features/authentication/data/model/user/user_model.dart';
import 'package:ichargeon/features/authentication/domain/repositories/auth_repository.dart';
import 'package:ichargeon/features/home/presentation/bloc/home_bloc.dart';

part 'authentication_event.dart';
part 'authentication_state.dart';
part 'authentication_bloc.freezed.dart';

class AuthenticationBloc
    extends Bloc<AuthenticationEvent, AuthenticationState> {
  AuthRepository authRepository;
  AuthenticationBloc({required this.authRepository}) : super(_Initial()) {
    on<AuthenticationEvent>((event, emit) async {
      UserModel? userModel;
      await event.when(started: () {
        emit(AuthenticationState.initial());
      }, getUserData: () async {
        emit(AuthenticationState.loading());
        var result = await authRepository.getUserProfile();
        result.fold((error) {
          emit(AuthenticationState.errors(error: error));
        }, (userData) {
          userModel = userData;
          if (userModel != null) {
            emit(AuthenticationState.userData(user: userModel!));
          }
        });
      }, sentOTP: (phone, context, enableNavigation) async {
        emit(AuthenticationState.loading());
        var result = await authRepository.sentOtp(phone: phone);
        EasyLoading.dismiss();
        result.fold((error) {
          final msg = error.toLowerCase();
          if (msg.contains("mobile") || msg.contains("phone")) {
            emit(AuthenticationState.errors(phoneError: error));
          } else {
            showToast(error);
          }
        }, (success) {
          emit(AuthenticationState.otpSent());
          if (enableNavigation) {
            Future.microtask(() {
              if (context.mounted) {
                context.push(Routes.VERIFY_OTP, extra: phone);
              }
            });
          }
        });
      }, verifyOTP: (phone, otp, context) async {
        emit(AuthenticationState.loading());
        var result = await authRepository.verifyOtp(phone: phone, otp: otp);
        EasyLoading.dismiss();
        result.fold((error) {
          final msg = error.toLowerCase();
          if (msg.contains("otp") || msg.contains("invalid")) {
            emit(AuthenticationState.errors(otpError: error));
          } else {
            showToast(error);
          }
        }, (user) {
          emit(AuthenticationState.userData(user: user));
          Future.microtask(() {
            if (context.mounted) {
              if (user.isGuest) {
                GoRouter.of(context).go(Routes.ONE_TIME_SETUP, extra: user);
              } else {
                GoRouter.of(context).go(Routes.HOME);
              }
            }
          });
        });
      }, registerUser: (name, dob, profile, refferal, email, context,
          enableNavigation, refreshApi) async {
        var result = await authRepository.registerUser(
          name: name,
          dob: dob,
          profileImage: profile,
          refferal: refferal,
          email: email,
        );
        EasyLoading.dismiss();
        result?.fold((error) {
          final msg = error.toLowerCase();
          if (msg.contains("phone") || msg.contains("mobile")) {
            emit(AuthenticationState.errors(phoneError: error));
          } else if (msg.contains("email")) {
            emit(AuthenticationState.errors(emailError: error));
          } else {
            showToast(error);
          }
        }, (status) {
          if (status && refreshApi) {
            add(AuthenticationEvent.getUserData());
          }
          if (status && enableNavigation) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!context.mounted) {
                return;
              }
              GoRouter.of(context).go(Routes.HOME);
            });
          } else {
            EasyLoading.dismiss();
          }
        });
      }, logout: () async {
        emit(AuthenticationState.loading());
        var status = await authRepository.logout();
        if (status) {
          resetNavigationToHome();
          LocationService().updateLocationRequest(
            value: false,
          );
          LocationService().updateNavigatedToLocationSettings(
            value: false,
          );
          final context = navigatorKey.currentContext;
          if (context != null && context.mounted) {
            context.read<HomeBloc>().add(const HomeEvent.initialize());
            SchedulerBinding.instance.addPostFrameCallback((_) {
              final safeContext = navigatorKey.currentContext;
              if (safeContext != null) {
                GoRouter.of(safeContext).replace(Routes.LOGIN);
              }
            });
          }
        }
        emit(AuthenticationState.initial());
      }, deleteAccount: () async {
        emit(AuthenticationState.loading());
        var status = await authRepository.deleteUserAccount();
        EasyLoading.dismiss();
        if (status) {
          resetNavigationToHome();
          LocationService().updateLocationRequest(
            value: false,
          );
          LocationService().updateNavigatedToLocationSettings(
            value: false,
          );
          final context = navigatorKey.currentContext;
          if (context != null) {
            if (context.mounted) {
              context.read<HomeBloc>().add(const HomeEvent.initialize());
            }
            SchedulerBinding.instance.addPostFrameCallback((_) {
              final safeContext = navigatorKey.currentContext;
              if (safeContext != null) {
                GoRouter.of(safeContext).replace(Routes.LOGIN);
              }
            });
          }
        }
        emit(AuthenticationState.initial());
      });
    });
  }
}
