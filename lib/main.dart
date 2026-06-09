import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_webapp/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:product_webapp/core/utils/show_snackbar.dart';
import 'package:product_webapp/features/auth/presentation/view/login/login_screen.dart';
import 'package:product_webapp/features/homescreen/presentation/view/homescreen/homescreen.dart';
import 'package:product_webapp/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:product_webapp/features/homescreen/presentation/bloc/products_bloc.dart';
import 'package:product_webapp/init_dependency.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependency();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => serviceLocator<AuthBloc>(),
        ),
        BlocProvider(
          create: (context) =>
              serviceLocator<ProductsBloc>()..add(FetchProductCategories()),
        ),
        BlocProvider(
          create: (context) => serviceLocator<CartBloc>(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hexashop',
      theme: ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const _AppEntry(),
    );
  }
}

class _AppEntry extends StatefulWidget {
  const _AppEntry();

  @override
  State<_AppEntry> createState() => _AppEntryState();
}

class _AppEntryState extends State<_AppEntry> {
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthSessionChecked());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (previous, current) =>
          (previous is AuthSuccess && current is AuthInitial) ||
          current is AuthFailure,
      listener: (context, state) {
        if (state is AuthInitial) {
          context.read<CartBloc>().add(CartResetEvent());
        }
        if (state is AuthFailure) {
          showSnackBar(context, state.message);
        }
      },
      child: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state is AuthSuccess) {
            return const Homescreen();
          }
          if (state is AuthLoading) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }
          return const LoginScreen();
        },
      ),
    );
  }
}
