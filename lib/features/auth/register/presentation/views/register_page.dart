import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:property_management/core/functions/check_internet_connectione.dart';
import 'package:property_management/core/widgets/show_message.dart';
import 'package:property_management/core/widgets/upper_waves.dart';
import 'package:property_management/features/auth/register/data/models/register_model.dart';
import 'package:property_management/features/auth/register/data/repo/register_repo.dart';
import 'package:property_management/features/auth/register/presentation/manager/RegisterFormState/register_form_state_cubit.dart';
import 'package:property_management/features/auth/register/presentation/manager/register/register_cubit.dart';
import 'package:property_management/features/auth/register/presentation/views/widgets/register_submit_button.dart';
import 'package:property_management/features/location/presentation/manager/city/city_cubit.dart';
import 'package:property_management/features/auth/register/presentation/manager/date/date_cubit.dart';
import 'package:property_management/features/auth/register/presentation/views/widgets/register_clip_path_section.dart';
import 'package:property_management/features/auth/register/presentation/views/widgets/register_form_section.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key, required this.registerRepo});
  final RegisterRepo registerRepo;
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final formKey = GlobalKey<FormState>();
  late final RegisterFormStateCubit formCubit;

  @override
  void initState() {
    super.initState();
    formCubit = RegisterFormStateCubit();
  }

  @override
  void dispose() {
    formCubit.disposeControllers();
    formCubit.close();
    super.dispose();
  }

  bool validateForm(
    BuildContext context,
    RegisterFormStateState state,
    String? date,
  ) {
    if (!(formKey.currentState?.validate() ?? false)) return false;
    if (state.cityId == null) {
      showSnackBar(context, 'Please select a state and a city');
      return false;
    }
    if (state.gender == null) {
      showSnackBar(context, 'Please select a gender');
      return false;
    }
    if (date == null) {
      showSnackBar(context, 'Please select your birth date');
      return false;
    }
    return true;
  }

  RegisterModel buildModel(RegisterFormStateState state, String date) {
    return RegisterModel(
      firstName: state.firstName.text.trim(),
      lastName: state.lastName.text.trim(),
      email: state.email.text.trim(),
      password: state.password.text,
      passwordConfirmation: state.passwordConfirmation.text,
      contactPhone: state.phone.text.trim(),
      gender: state.gender!,
      birthDate: date,
      job: state.job.text,
      street: state.street.text,
      cityId: state.cityId!,
      imagePath: state.image,
    );
  }

  Future<void> onRegisterPressed(
    BuildContext context,
    RegisterFormStateState state,
    String? date,
  ) async {
    if (!validateForm(context, state, date)) return;
    if (!await checkInternetConnection()) {
      showSnackBar(context, 'No internet connection');
      return;
    }
    final model = buildModel(state, date!);
    context.read<RegisterCubit>().postRegister(model);
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: formCubit),
        BlocProvider<DateCubit>(create: (_) => DateCubit()),
        BlocProvider(create: (_) => RegisterCubit(widget.registerRepo)),
      ],
      child: BlocBuilder<RegisterFormStateCubit, RegisterFormStateState>(
        builder: (context, formState) {
          final date = context.watch<DateCubit>().state.date;
          return SafeArea(
            child: Scaffold(
              backgroundColor: Colors.white,
              body: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      UpperWaves(
                        height: h * 0.4,
                        child: RegisterClipPathSection(
                          onImageSelected: (image) => formCubit.setImage(image),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: w * 0.065),
                        child: Column(
                          children: [
                            RegisterFormSection(
                              firstNameController: formState.firstName,
                              lastNameController: formState.lastName,
                              emailController: formState.email,
                              passwordController: formState.password,
                              passwordConfirmController:
                                  formState.passwordConfirmation,
                              numberController: formState.phone,
                              jobController: formState.job,
                              streetController: formState.street,
                              selectedGender: formState.gender,
                              onGenderChanged: (val) {
                                if (val != null) {
                                  formCubit.selectGender(val);
                                }
                              },
                              onStateChanged: (name, id) {
                                formCubit.selectState(name, id);
                                context.read<CityCubit>().getCitiesByState(
                                  id: id,
                                );
                              },
                              onCityChanged: (name, id) {
                                formCubit.selectCity(id, name);
                              },
                            ),
                            SizedBox(height: h * 0.025),
                            RegisterSubmitButton(
                              email: formState.email.text,
                              onTap: () =>
                                  onRegisterPressed(context, formState, date),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: h * 0.06),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
