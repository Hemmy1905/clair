import 'package:clair/core/router/app_router.dart';
import 'package:clair/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:clair/features/auth/data/services/firebase_auth_service.dart';
import 'package:clair/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:clair/features/auth/presentation/bloc/auth_event.dart';
// import 'package:clair/features/auth/presentation/pages/wrapper.dart';
// import 'package:clair/features/auth/domain/repositories/auth_repository.dart';
import 'package:clair/firebase_options.dart';
// import 'package:clair/pages/home_page.dart';
// import 'package:clair/pages/login_page.dart';
// import 'package:clair/pages/login_page.dart';
// import 'package:clair/pages/signup_page.dart';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepository = AuthRepositoryImpl(FirebaseAuthService());
    return MultiBlocProvider(
      providers: [
        BlocProvider(create:(_)=> AuthBloc(authRepository)..add(AuthInitialEvent())),
      ],
      child: MaterialApp.router(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        routerConfig: appRouter,
      ),
    );
  }
}
