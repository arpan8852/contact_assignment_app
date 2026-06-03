import 'package:contact_assignment_app/presentation/bloc/contactbloc/contact_bloc.dart';
import 'package:contact_assignment_app/presentation/bloc/contactbloc/contact_event.dart';
import 'package:contact_assignment_app/presentation/bloc/contactbloc/contact_state.dart';
import 'package:contact_assignment_app/presentation/screens/add_contact_screen.dart';
import 'package:contact_assignment_app/presentation/screens/contact_profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContactsAllScreen extends StatefulWidget {
  const ContactsAllScreen({super.key});

  @override
  State<ContactsAllScreen> createState() => _ContactsAllScreenState();
}

class _ContactsAllScreenState extends State<ContactsAllScreen> {
  @override
  void initState() {
    //intial contact data fetch
    context.read<ContactBloc>().add(FetchContactEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContactBloc, ContactState>(
      builder: (context, state) {
        if (state.contactModel.isEmpty) {
          return const Center(child: Text("No Contacts added yet!"));
        }

        return Padding(
          padding: EdgeInsetsGeometry.only(top: 20),
          child: ListView.builder(
            itemCount: state.contactModel.length,
            itemBuilder: (context, index) {
              final contacts = state.contactModel[index];
              return TweenAnimationBuilder(
                tween: Tween<double>(begin: 0, end: 1),
                duration: Duration(milliseconds: 300 + (index * 100)),
                builder: (context, value, child) {
                  return Transform.translate(
                    offset: Offset(0, 30 * (1 - value)),

                    child: Opacity(opacity: value, child: child),
                  );
                },
                child: Card(
                  elevation: 3,
                  color: Colors.grey.shade500,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 10,
                  ),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.shade100,
                      child: Text(contacts.name[0].toUpperCase()),
                    ),
                    title: Text(contacts.name),
                    subtitle: Text(contacts.email),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    AddContactScreen(contactModel: contacts),
                              ),
                            );
                          },
                          icon: const Icon(Icons.edit),
                        ),
                        IconButton(
                          onPressed: () {
                            //show alert dialog
                            showDialog(
                              context: context,
                              builder: (dialogContext) {
                                return AlertDialog(
                                  backgroundColor: Colors.grey.shade500,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  title: Row(
                                    children: [
                                      Icon(
                                        Icons.delete_outline_rounded,
                                        color: Colors.red,
                                        size: 30,
                                      ),

                                      const SizedBox(width: 10),

                                      const Text(
                                        "Delete Contact",
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                  content: const Text(
                                    "Are you sure want to delete this contact?",
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(dialogContext);
                                      },
                                      child: const Text("Cancel"),
                                    ),

                                    TextButton(
                                      onPressed: () {
                                        context.read<ContactBloc>().add(
                                          DeleteContactEvent(
                                            contactModel: contacts,
                                          ),
                                        );

                                        Navigator.pop(dialogContext);
                                      },
                                      child: const Text(
                                        "Delete",
                                        style: TextStyle(color: Colors.red),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );
                            //trigger event for delete
                          },
                          icon: const Icon(
                            Icons.delete_rounded,
                            color: Colors.deepOrangeAccent,
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ContactProfileScreen(contactModel: contacts),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
