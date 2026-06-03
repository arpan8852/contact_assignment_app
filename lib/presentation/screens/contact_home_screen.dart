import 'package:contact_assignment_app/presentation/bloc/contacthomebloc/contacthome_bloc.dart';
import 'package:contact_assignment_app/presentation/bloc/contacthomebloc/contacthome_event.dart';
import 'package:contact_assignment_app/presentation/bloc/contacthomebloc/contacthome_state.dart';
import 'package:contact_assignment_app/presentation/screens/add_contact_screen.dart';
import 'package:contact_assignment_app/presentation/widgets/contacts_all_screen.dart';

import 'package:contact_assignment_app/presentation/widgets/favorite_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContactHomeScreen extends StatefulWidget {
  const ContactHomeScreen({super.key});

  @override
  State<ContactHomeScreen> createState() => _ContactHomeScreenState();
}

class _ContactHomeScreenState extends State<ContactHomeScreen> {
  List<Widget> pages = [const ContactsAllScreen(), const FavoriteScreen()];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<ContacthomeBloc, ContacthomeState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.grey.shade700,
            appBar: AppBar(
              elevation: 2,
              scrolledUnderElevation: 2,

              backgroundColor: Colors.grey.shade300,

              surfaceTintColor: Colors.transparent,

              centerTitle: true,

              title: Text(
                state.selectedIndex == 0 ? 'My Contacts' : 'Favorite Contacts',
              ),
              leading: const Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.black87,
              ),
            ),
            floatingActionButton: state.selectedIndex == 0
                ? FloatingActionButton(
                    backgroundColor: Colors.grey.shade300,
                    foregroundColor: (Colors.grey.shade800),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AddContactScreen(),
                        ),
                      );
                    },
                    child: const Icon(Icons.add),
                  )
                : null,
            bottomNavigationBar: BlocBuilder<ContacthomeBloc, ContacthomeState>(
              builder: (context, state) {
                return BottomNavigationBar(
                  currentIndex: state.selectedIndex,
                  onTap: (value) {
                    context.read<ContacthomeBloc>().add(
                      ChangeIndexEvent(selectedIndex: value),
                    );
                  },
                  type: BottomNavigationBarType.fixed,

                  backgroundColor: Colors.grey.shade300,

                  elevation: 10,

                  selectedItemColor: Colors.grey.shade900,

                  unselectedItemColor: Colors.grey.shade900,

                  selectedLabelStyle: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),

                  unselectedLabelStyle: const TextStyle(fontSize: 12),

                  items: const [
                    BottomNavigationBarItem(
                      label: 'contacts',
                      icon: Icon(Icons.contact_page_outlined),
                      activeIcon: Icon(Icons.contact_page),
                    ),
                    BottomNavigationBarItem(
                      label: 'favorites',
                      icon: Icon(Icons.star_border_outlined),
                      activeIcon: Icon(Icons.star),
                    ),
                  ],
                );
              },
            ),

            body: pages[state.selectedIndex],
          );
        },
      ),
    );
  }
}
