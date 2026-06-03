import 'package:contact_assignment_app/presentation/bloc/contactbloc/contact_bloc.dart';
import 'package:contact_assignment_app/presentation/bloc/contactbloc/contact_event.dart';
import 'package:contact_assignment_app/presentation/model/contact_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactProfileScreen extends StatelessWidget {
  final ContactModel contactModel;
  const ContactProfileScreen({super.key, required this.contactModel});

  @override
  Widget build(BuildContext context) {
    final toggleFavorite = contactModel.isFavorite;
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          elevation: 2,
          scrolledUnderElevation: 2,
      
          backgroundColor: Colors.grey.shade300,
      
          surfaceTintColor: Colors.transparent,
      
          centerTitle: true,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.black87,
            ),
          ),
          title: const Text("Contact Details"),
          actions: [
            IconButton(
              onPressed: () {
                context.read<ContactBloc>().add(
                  ToggleFavoriteEvent(contactModel: contactModel),
                );
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    behavior: SnackBarBehavior.floating,
                    backgroundColor: Colors.grey.shade500,
                    margin: const EdgeInsets.all(12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                       content: Text(
                      toggleFavorite
                          ? '${contactModel.name} removed from favorites'
                          : '${contactModel.name} added to favorites',
                  ),),
                );
               
              },
              icon: Icon(
                toggleFavorite ? Icons.star : Icons.star_border,
                color: Colors.amber,
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),
      
              CircleAvatar(
                radius: 60,
                backgroundColor: Colors.blue.shade100,
      
                child: Text(
                  contactModel.name[0].toUpperCase(),
                  style: const TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 20),
      
              Text(
                contactModel.name,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
      
              const SizedBox(height: 30),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.phone)),
                  title: const Text("Phone Number"),
                  subtitle: Text('+91 - ${contactModel.pNumber}'),
                ),
              ),
      
              // SizedBox(
              //   width: double.infinity,
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.spaceAround,
              //     children: [
              //       Icon(Icons.phone),
              //       Text("Phone Number"),
              //       Text(contactModel.pNumber),
              //     ],
              //   ),
              // ),
              const SizedBox(height: 10),
      
              // SizedBox(
              //   width: double.infinity,
              //   child: Row(
              //     mainAxisAlignment: MainAxisAlignment.spaceAround,
              //     children: [
              //       Icon(Icons.email),
              //       Text("Email"),
              //       Text(contactModel.email),
              //     ],
              //   ),
              // ),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.email)),
                  title: const Text("Email"),
                  subtitle: Text(contactModel.email),
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
      
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 2,
                  ),
                  onPressed: () async {
                    await makeCall(contactModel.pNumber);
                  },
      
                  icon: const Icon(Icons.call),
      
                  label: Text("Call ${contactModel.name}"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> makeCall(String pNumber) async {
    final Uri uri = Uri(scheme: 'tel', path: pNumber);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
