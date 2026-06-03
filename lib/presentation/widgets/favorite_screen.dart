import 'package:contact_assignment_app/presentation/bloc/contactbloc/contact_bloc.dart';
import 'package:contact_assignment_app/presentation/bloc/contactbloc/contact_event.dart';
import 'package:contact_assignment_app/presentation/bloc/contactbloc/contact_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContactBloc, ContactState>(
      builder: (context, state) {
        //add favorite contact list
        final favoriteList = state.contactModel
            .where((ele) => ele.isFavorite)
            .toList();

        if (favoriteList.isEmpty) {
          return const Center(child: Text("No Favorite Contacts!"));
        }

        return Padding(
          padding: const EdgeInsets.only(top: 20),
          child: ListView.builder(
            itemCount: favoriteList.length,
            itemBuilder: (context, index) {
              final favContact = favoriteList[index];

              return TweenAnimationBuilder(
                duration: Duration(milliseconds: 300 + (index * 100)),

                tween: Tween<double>(begin: 0, end: 1),

                builder: (context, value, child) {
                  return Transform.scale(scale: value, child: child);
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
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue.shade100,
                      child: Text(favContact.name[0].toUpperCase()),
                    ),

                    title: Text(favContact.name),

                    subtitle: Text(favContact.email),

                    trailing: IconButton(
                      onPressed: () {
                        context.read<ContactBloc>().add(
                          ToggleFavoriteEvent(contactModel: favContact),
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            behavior: SnackBarBehavior.floating,
                            backgroundColor: Colors.grey.shade500,
                            margin: const EdgeInsets.all(12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            content: Text(
                              '${favContact.name} removed from favorites',
                            ),
                          ),
                        );
                      },

                      icon: const Icon(Icons.star, color: Colors.deepPurpleAccent),
                    ),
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
