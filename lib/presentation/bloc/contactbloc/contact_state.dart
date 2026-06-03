 

import 'package:contact_assignment_app/presentation/model/contact_model.dart';

class ContactState {
  final List<ContactModel> contactModel;

  ContactState({required this.contactModel});

  ContactState copyWith({List<ContactModel>? contactModel}) {
    return ContactState(contactModel: contactModel ?? this.contactModel);
  }
}
