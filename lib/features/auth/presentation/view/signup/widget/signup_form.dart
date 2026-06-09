import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_webapp/core/common/widgets/loader.dart';
import 'package:product_webapp/core/theme/app_colors.dart';
import 'package:product_webapp/core/utils/show_snackbar.dart';
import 'package:product_webapp/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:product_webapp/features/auth/presentation/view/login/login_screen.dart';
import 'package:product_webapp/features/auth/presentation/view/signup/signup_screen.dart';
import 'package:product_webapp/features/auth/presentation/widgets/auth_form.dart';

import '../../../widgets/custom_button.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSignUp() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
        AuthSignUp(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
          confirmPassword: _confirmPasswordController.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if(state is AuthSuccess){
          showSnackBar(context, 'Created successfully');
        }
        if(state is AuthFailure){
          showSnackBar(context, state.message);
        }
      },
      builder: (context, state) {
        if(state is AuthLoading){
         return const Loader(); 
        }
        return Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AuthField(
                controller: _emailController,
                label: 'Email',
                hintText: 'Enter Your Email',
                obscureText: false,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your Email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              AuthField(
                controller: _passwordController,
                label: 'Password',
                hintText: 'Enter Your Password',
                obscureText: _obscurePassword,
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(() => _obscurePassword = !_obscurePassword);
                  },
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.textMuted,
                    size: 20,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20),
              AuthField(
                controller: _confirmPasswordController,
                label: 'Confirm Password',
                hintText: 'Enter Your Password',
                obscureText: _obscureConfirmPassword,
                suffixIcon: IconButton(
                  onPressed: () {
                    setState(
                      () => _obscureConfirmPassword = !_obscureConfirmPassword,
                    );
                  },
                  icon: Icon(
                    _obscureConfirmPassword
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: AppColors.textMuted,
                    size: 20,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter your password';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 28),
              PrimaryButton(label: 'Sign Up', onPressed: _onSignUp),
              const SizedBox(height: 16),
              OutlinedCustomButton(
                label: 'Go To Login Screen',
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
