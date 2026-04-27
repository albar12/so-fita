import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:latlong2/latlong.dart';
import '/path.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> with TickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Offset> slideAnimation;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final FocusNode emailFocusNode = FocusNode();
  final FocusNode passwordFocusNode = FocusNode();

  late AuthCubit _cubit;

  LatLng? userLocation;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: setTransparentSystemUI(
        customNavigationColor: ColorConstant.shadesWhite,
        customStatusBarBrightness: Brightness.dark,
      ),
      child: BlocProvider.value(
        value: _cubit,
        child: BlocConsumer<AuthCubit, AuthState>(
          listener: (context, state) {
            _handleListener(context, state);
          },
          builder: (context, state) {
            return PopScope(
              canPop: false,
              onPopInvoked: (didPop) {
                if (didPop) return;

                AlertHelper.confirmDialog(
                  context,
                  "Keluar",
                  "Apakah Anda ingin menutup aplikasi atau tetap melanjutkan?",
                  onTap: () {
                    if (context.mounted) {
                      exit(0);
                    }
                  },
                );
              },
              child: Scaffold(
                backgroundColor: ColorConstant.shadesWhite,
                body: LayoutBuilder(
                  builder: (context, constraints) {
                    return AuthContent(
                      animationController: animationController,
                      slideAnimation: slideAnimation,
                      emailController: emailController,
                      passwordController: passwordController,
                      emailFocusNode: emailFocusNode,
                      passwordFocusNode: passwordFocusNode,
                      keyForm: formKey,
                      cubit: _cubit,
                      state: state,
                    );
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _handleListener(BuildContext context, AuthState state) {
    if (state is AuthFailure && state.data.failure.isSome()) {
      state.data.failure.fold(() {}, (some) {
        snackbarError(message: some.meta.message, context: context);
      });
    }

    if (state is AuthLoaded) {
      if (state.data.loginSuccess) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => InventorySoScreen()),
          (route) => false,
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _cubit = AuthCubit(
      di.get<AuthRepository>(param1: di.get<AuthRemoteDatasource>(), param2: di.get<AppDatabase>()),
    );

    // Controller untuk animasi teks
    animationController = AnimationController(vsync: this, duration: const Duration(seconds: 1));

    slideAnimation = Tween<Offset>(
      begin: Offset.zero, // mulai dari tengah
      end: const Offset(0, -0.3),
    ).animate(CurvedAnimation(parent: animationController, curve: Curves.easeInOutCubic));

    Future.delayed(const Duration(milliseconds: 500), () {
      animationController.forward().whenComplete(() async {
        _cubit.showContent();
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passwordController.dispose();

    // focus node
    emailFocusNode.dispose();
    passwordFocusNode.dispose();
    _cubit.close();
  }
}
