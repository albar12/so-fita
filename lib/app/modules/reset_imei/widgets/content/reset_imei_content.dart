import 'package:flutter/material.dart';
import '/path.dart';

class ResetImeiContent extends StatelessWidget {
  const ResetImeiContent({
    super.key,
    required this.emailController,
    required this.emailFocusNode,
    required this.keyForm,
    required this.cubit,
    required this.state,
  });

  final TextEditingController emailController;
  final GlobalKey<FormState> keyForm;
  final FocusNode emailFocusNode;
  final ResetImeiCubit cubit;
  final ResetImeiState state;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);

    return SingleChildScrollView(
      reverse: true,
      child: Column(
        children: [
          SizedBox(height: size.height / 8),
          Row(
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
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
            child: _content(context, size),
          ),
        ],
      ),
    );
  }

  Widget _content(BuildContext context, Size size) {
    return Form(
      autovalidateMode: AutovalidateMode.onUserInteraction,
      key: keyForm,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Reset Imei",
            style: FontFamilyConstant.primaryFont.copyWith(
              fontWeight: FontWeight.w500,
              fontSize: ScaleSize.getAdjustedFontSize(context, 32),
              color: ColorConstant.navyBlue,
            ),
          ),
          SizedBox(height: 10),
          Text(
            "Please enter your email to reset imei",
            textAlign: TextAlign.center,
            style: FontFamilyConstant.primaryFont.copyWith(
              color: ColorConstant.navyBlue,
              fontWeight: FontWeight.w500,
              fontSize: ScaleSize.getAdjustedFontSize(context, 14),
            ),
          ),
          const SizedBox(height: 24),
          _headerInputField(context, "Email", isMandatory: true),
          SizedBox(height: 8),
          CustomTextFormField(
            keyboardType: TextInputType.text,
            textInputAction: TextInputAction.done,
            hintText: "enter your email",
            controller: emailController,
            focusNode: emailFocusNode,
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
          SizedBox(height: 30),
          Row(
            children: [
              Expanded(
                flex: 1,
                child: CustomButton(
                  backgroundColor: ColorConstant.tealBlue,
                  colorText: ColorConstant.shadesWhite,
                  isLoading: state is ResetImeiLoading,
                  title: "Kembali",
                  useGradient: false,
                  withShadow: false,
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (context) => AuthScreen()),
                      (route) => false,
                    );
                  },
                  radius: 12,
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                flex: 1,
                child: CustomButton(
                  backgroundColor: ColorConstant.navyBlue,
                  colorText: ColorConstant.shadesWhite,
                  isLoading: state is ResetImeiLoading,
                  title: "Reset Imei",
                  useGradient: false,
                  withShadow: false,
                  onTap: () {
                    if (keyForm.currentState!.validate()) {
                      cubit.resetImei(emailController.text);
                    }
                  },
                  radius: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _headerInputField(BuildContext context, String label, {bool isMandatory = false}) {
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
