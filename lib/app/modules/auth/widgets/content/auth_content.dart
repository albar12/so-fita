import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '/path.dart';

class AuthContent extends StatefulWidget {
  const AuthContent({
    super.key,
    required this.animationController,
    required this.slideAnimation,
    required this.emailController,
    required this.passwordController,
    required this.emailFocusNode,
    required this.passwordFocusNode,
    required this.keyForm,
    required this.cubit,
    required this.state,
  });

  final AnimationController animationController;
  final Animation<Offset> slideAnimation;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final GlobalKey<FormState> keyForm;
  final FocusNode emailFocusNode;
  final FocusNode passwordFocusNode;
  final AuthCubit cubit;
  final AuthState state;

  @override
  State<AuthContent> createState() => _AuthContentState();
}

class _AuthContentState extends State<AuthContent> {
  bool isObscure = true;
  bool isRemember = false;
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return SingleChildScrollView(
      reverse: true,
      child: SizedBox(
        height: size.height,
        child: Stack(
          alignment: Alignment.center,
          children: [
            SlideTransition(
              position: widget.slideAnimation,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset("assets/images/img_logo_bpl.png"),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Beyond",
                        style: FontFamilyConstant.primaryFont.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: ScaleSize.getAdjustedFontSize(context, 24),
                          color: ColorConstant.navyBlue,
                        ),
                      ),
                      Text(
                        "Payment",
                        style: FontFamilyConstant.primaryFont.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: ScaleSize.getAdjustedFontSize(context, 24),
                          color: ColorConstant.navyBlue,
                        ),
                      ),
                      Text(
                        "Lifecycle",
                        style: FontFamilyConstant.primaryFont.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: ScaleSize.getAdjustedFontSize(context, 24),
                          color: ColorConstant.navyBlue,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            widget.state.data.showContent
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                    child: _content(context, size),
                  )
                : const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }

  Widget _content(BuildContext context, Size size) {
    return Form(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      key: widget.keyForm,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: size.height / 3.5),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Wolcome to Stok Opname",
                textAlign: TextAlign.center,
                style: FontFamilyConstant.primaryFont.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: ScaleSize.getAdjustedFontSize(context, 24),
                  color: ColorConstant.navyBlue,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Warehouse Reporting App",
                textAlign: TextAlign.center,
                style: FontFamilyConstant.primaryFont.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: ScaleSize.getAdjustedFontSize(context, 18),
                  color: ColorConstant.navyBlue,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _headerInputField("Email", isMandatory: true),
          SizedBox(height: 8),
          CustomTextFormField(
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            hintText: "enter your email",
            controller: widget.emailController,
            focusNode: widget.emailFocusNode,
            label: "Email",
            mandatory: true,
            disable: false,
            prefixIcon: Icon(Icons.email_outlined, size: 16),
            validator: (value) {
              if (value!.isEmpty) {
                return "email wajib di isi";
              }
              return null;
            },
          ),

          const SizedBox(height: 16),
          _headerInputField("Password", isMandatory: true),
          SizedBox(height: 8),
          CustomTextFormField(
            obscureText: isObscure,
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.done,
            controller: widget.passwordController,
            focusNode: widget.passwordFocusNode,
            hintText: "enter your password",
            label: "Password",
            mandatory: true,
            disable: false,
            prefixIcon: Icon(Icons.key_outlined, size: 16),
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  isObscure = !isObscure;
                });
              },
              icon: Icon(isObscure ? Icons.visibility_off : Icons.visibility, size: 16),
            ),
            validator: (value) {
              if (value!.isEmpty) {
                return "password wajib di isi";
              }
              return null;
            },
          ),
          SizedBox(height: 30),
          // button
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: size.width / 1.1,
                child: CustomButton(
                  backgroundColor: ColorConstant.navyBlue,
                  colorText: ColorConstant.shadesWhite,
                  isLoading: widget.state is AuthLoading,
                  title: "Login",
                  useGradient: false,
                  withShadow: false,
                  onTap: () async {
                    if (widget.keyForm.currentState!.validate()) {
                      var storage = di.get<BaseStorage>();
                      var devideId = await storage.getString("device-id");
                      var tokenFCM = await storage.getString("tokenFCM");
                      PackageInfo packageInfo = await PackageInfo.fromPlatform();
                      var request = LoginRequestDto(
                        email: widget.emailController.text,
                        password: widget.passwordController.text,
                        deviceId: devideId ?? 'device_id not found',
                        tokenFCM: tokenFCM ?? "token_fcm not found",
                        versionApk: packageInfo.version,
                      );

                      widget.cubit.login(request);
                    }
                  },
                  radius: 12,
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              InkWell(
                child: Text(
                  "Reset Imei",
                  style: FontFamilyConstant.primaryFont.copyWith(
                    fontSize: ScaleSize.getAdjustedFontSize(context, 14),
                    fontWeight: FontWeight.w500,
                    color: ColorConstant.navyBlue,
                  ),
                ),
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => ResetImeiScreen()),
                    (route) => false,
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _headerInputField(String label, {bool isMandatory = false}) {
    return Row(
      children: [
        Text(
          label,
          style: FontFamilyConstant.primaryFont.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: ScaleSize.getAdjustedFontSize(context, 14),
            color: ColorConstant.navyBlue,
          ),
        ),
        if (isMandatory)
          Text(
            "*",
            style: FontFamilyConstant.primaryFont.copyWith(
              color: ColorConstant.redOrange,
              fontWeight: FontWeight.w400,
              fontSize: ScaleSize.getAdjustedFontSize(context, 14),
            ),
          ),
      ],
    );
  }
}
