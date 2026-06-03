import 'package:contact_assignment_app/presentation/bloc/contactbloc/contact_bloc.dart';
import 'package:contact_assignment_app/presentation/bloc/contacthomebloc/contacthome_bloc.dart';
import 'package:contact_assignment_app/presentation/screens/contact_home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ContacthomeBloc()),
        BlocProvider(create: (_) => ContactBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: const ContactHomeScreen(),
      ),
    );
  }
}
