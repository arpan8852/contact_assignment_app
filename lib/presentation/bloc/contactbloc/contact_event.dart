 

import 'package:contact_assignment_app/presentation/model/contact_model.dart';

sealed class ContactEvent {}

//initial data fetch event
class FetchContactEvent extends ContactEvent {}

//add contact event
class AddContactEvent extends ContactEvent {
  final ContactModel contactModel;

  AddContactEvent({required this.contactModel});
}

//update contact event
class UpdateContactEvent extends ContactEvent {
  final ContactModel contactModel;

  UpdateContactEvent({required this.contactModel});
}

//delete contact event
class DeleteContactEvent extends ContactEvent {
  final ContactModel contactModel;
  DeleteContactEvent({required this.contactModel});
}

//favorite contact event
class ToggleFavoriteEvent extends ContactEvent {
  final ContactModel contactModel;

  ToggleFavoriteEvent({
    required this.contactModel,
  });
}