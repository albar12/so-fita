import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '/path.dart';

class ResetImeiScreen extends StatefulWidget {
  const ResetImeiScreen({super.key});

  @override
  State<ResetImeiScreen> createState() => _ResetImeiScreenState();
}

class _ResetImeiScreenState extends State<ResetImeiScreen> {
  late ResetImeiCubit _cubit;
  TextEditingController emailController = TextEditingController();
  FocusNode emailFocusNode = FocusNode();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _cubit,
      child: BlocConsumer<ResetImeiCubit, ResetImeiState>(
        listener: (context, state) {
          _handleListener(context, state);
        },
        builder: (context, state) {
          return PopScope(
            canPop: false,
            onPopInvoked: (didPop) {
              if (didPop) {
                return;
              }

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => AuthScreen()),
                (route) => false,
              );
            },
            child: Scaffold(
              backgroundColor: ColorConstant.shadesWhite,
              body: LayoutBuilder(
                builder: (context, constraints) {
                  return ResetImeiContent(
                    emailController: emailController,
                    emailFocusNode: emailFocusNode,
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
    );
  }

  void _handleListener(BuildContext context, ResetImeiState state) {
    if (state is ResetImeiFailure && state.data.failure.isSome()) {
      state.data.failure.fold(() {}, (some) {
        snackbarError(message: "Terjadi kesalahan. Silahkan Periksa kembali.", context: context);
      });
    }

    if (state is ResetImeiLoaded) {
      if (state.data.resetSuccess) {
        snackbarSuccess(message: state.data.meta?.message ?? "", context: context);
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => AuthScreen()),
          (route) => false,
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _cubit = ResetImeiCubit(
      di.get<ResetImeiRepository>(
        param1: di.get<ResetImeiRemoteDatasource>(),
        param2: di.get<AppDatabase>(),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _cubit.close();
  }
}
