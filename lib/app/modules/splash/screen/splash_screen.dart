import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '/path.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late SplashCubit _cubit;
  bool isLoading = true;

  bool isAnimationReady = false; // agar build tidak error sebelum animasi siap

  List<Color> colorsMain = [
    ColorConstant.navyBlue,
    ColorConstant.darkPurple,
    ColorConstant.scarlet,
  ];

  List<Color> colorsSecond = [ColorConstant.shadesWhite, ColorConstant.shadesWhite];

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: setTransparentSystemUI(
        customNavigationColor: isLoading ? ColorConstant.tealBlue : ColorConstant.shadesWhite,
        customStatusBarBrightness: Brightness.dark,
      ),
      child: BlocProvider.value(
        value: _cubit,
        child: PopScope(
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
            backgroundColor: ColorConstant.tealBlue,
            body: BlocConsumer<SplashCubit, SplashState>(
              listener: (context, state) => _handleListener(context, state),
              builder: (context, state) {
                return Column(
                  children: [
                    SizedBox(height: size.height * 0.2),
                    Center(
                      child: Container(
                        width: size.width * 0.5,
                        height: size.width * 0.5,
                        decoration: BoxDecoration(color: ColorConstant.tealBlue),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(100),
                          child: Image.asset("assets/images/img_logo_app.png", fit: BoxFit.cover),
                        ),
                      ),
                    ),
                    Spacer(),
                    Column(
                      children: [
                        Text(
                          "from",
                          style: FontFamilyConstant.primaryFont.copyWith(
                            color: ColorConstant.shadesWhite,
                            fontSize: ScaleSize.getAdjustedFontSize(context, 16),
                          ),
                        ),
                        SizedBox(height: 8),
                        Image.asset(
                          "assets/images/img_logo_bpl_secondary.png",
                          width: size.width * 0.3,
                        ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void _handleListener(BuildContext context, SplashState state) {
    if (state is SplashLoaded) {
      setState(() {
        isLoading = false;
      });
      if (state.data.isLogin) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => InventorySoScreen()),
          (route) => false,
        );
      } else {
        Navigator.pushNamedAndRemoveUntil(context, RouteKeys.auth, (route) => false);
      }
    }

    if (state is SplashFailure && state.data.error.isSome()) {
      setState(() {
        isLoading = false;
      });
      Navigator.pushNamedAndRemoveUntil(context, RouteKeys.auth, (route) => false);
    }
  }

  @override
  void initState() {
    super.initState();
    _cubit = SplashCubit(
      di.get<AuthRepository>(param1: di.get<AuthRemoteDatasource>(), param2: di.get<AppDatabase>()),
    );

    Future.delayed(const Duration(seconds: 1), () {
      _cubit.init();
    });
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }
}
