import 'package:clair/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:clair/features/auth/presentation/bloc/auth_event.dart';
// import 'package:clair/features/auth/presentation/bloc/auth_event.dart';
import 'package:clair/features/auth/presentation/bloc/auth_state.dart';
import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthErrorState) {
          ScaffoldMessenger(child: SnackBar(content: Text(state.message)));
        }
      },

      builder: (context, state) {
        if (state is AuthAuthenticatedState) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.blueGrey,
              actions: [
                
                IconButton(
                  onPressed: () {
                    context.read<AuthBloc>().add(AuthSignOutEvent());
                  },
                  icon: Icon(Icons.logout),
                ),
              ],
            ),
            body: Center(child: Column(
              children: [
                CircleAvatar(
                  backgroundImage:context.read().authRepositry.getCurrentUser()?.photoURL!
                  
                ),
                Text(state.userId),
              ],
            )),
          );
        }
        if (state is AuthCheckConnectionState) {
          return Scaffold(
            body: Center(
              child: Column(
                children: [
                  Text("connectez-vous"),
                  ElevatedButton(onPressed: () {}, child: Text("verifier")),
                ],
              ),
            ),
          );
        }
        return Scaffold(body: Center(child: CircularProgressIndicator()));
      },
    );
  }
}
