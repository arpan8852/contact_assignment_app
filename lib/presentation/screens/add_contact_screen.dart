import 'package:contact_assignment_app/presentation/bloc/contactbloc/contact_bloc.dart';
import 'package:contact_assignment_app/presentation/bloc/contactbloc/contact_event.dart';
import 'package:contact_assignment_app/presentation/model/contact_model.dart';
import 'package:contact_assignment_app/presentation/widgets/custom_appbar.dart';
import 'package:contact_assignment_app/presentation/widgets/custom_textformfield.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddContactScreen extends StatefulWidget {
  final ContactModel? contactModel;
  const AddContactScreen({super.key, this.contactModel});

  @override
  State<AddContactScreen> createState() => _AddContactScreenState();
}

class _AddContactScreenState extends State<AddContactScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void initState() {
    //edit contact initial data
    if (widget.contactModel != null) {
      nameController.text = widget.contactModel!.name;
      emailController.text = widget.contactModel!.email;
      phoneController.text = widget.contactModel!.pNumber;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        
        appBar: CustomAppbar(
          title: widget.contactModel == null ? 'Add Contacts' : 'Edit Contacts',
        ),

        // AppBar(
        //   title: Text(
        //     widget.contactModel == null ? 'Add Contacts' : 'Edit Contacts',
        //   ),
        // ),
        body: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.blue.shade100,
                    child: widget.contactModel == null
                        ? const Icon(Icons.person, size: 50, color: Colors.blue)
                        : Text(
                            ' ${widget.contactModel!.name[0].toUpperCase()}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 30,
                            ),
                          ),
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    "Contact Details",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),
                  CustomTextFormField(
                    controller: nameController,
                    hintText: "Enter Name",
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Please enter name";
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: 15),
                  CustomTextFormField(
                    controller: emailController,
                    hintText: "Enter Email",
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Please enter email";
                      }

                      final emailRegex = RegExp(
                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                      );

                      if (!emailRegex.hasMatch(value)) {
                        return "please enter valid email";
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: 15),
                  CustomTextFormField(
                    controller: phoneController,
                    hintText: "Enter phone number",
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "please enter phone number";
                      }

                      if (value.length != 10) {
                        return "Phone number must be 10 digits";
                      }

                      return null;
                    },
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          if (widget.contactModel == null) {
                            context.read<ContactBloc>().add(
                              AddContactEvent(
                                contactModel: ContactModel(
                                  name: nameController.text,
                                  email: emailController.text,
                                  pNumber: phoneController.text,
                                ),
                              ),
                            );
                          } else {
                            context.read<ContactBloc>().add(
                              UpdateContactEvent(
                                contactModel: ContactModel(
                                  sno: widget.contactModel!.sno,
                                  name: nameController.text,
                                  email: emailController.text,
                                  pNumber: phoneController.text,
                                ),
                              ),
                            );
                          }

                          Navigator.pop(context);
                        }
                      },
                      child: const Text("Save"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
