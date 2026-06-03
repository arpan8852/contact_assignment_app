import 'package:contact_assignment_app/data/local/db_helper.dart';
import 'package:contact_assignment_app/presentation/bloc/contactbloc/contact_event.dart';
import 'package:contact_assignment_app/presentation/bloc/contactbloc/contact_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContactBloc extends Bloc<ContactEvent, ContactState> {
  DbHelper dbHelper = DbHelper.getInstance;
  ContactBloc() : super(ContactState(contactModel: [])) {
    on<FetchContactEvent>(_fetchContactEvent);
    on<AddContactEvent>(_addContactEvent);
    on<UpdateContactEvent>(_updateContactEvent);
    on<DeleteContactEvent>(_deleteContactEvent);
    on<ToggleFavoriteEvent>(_toggleFavoriteEvent);
  }

  Future<void> _fetchContactEvent(
    FetchContactEvent event,
    Emitter<ContactState> emit,
  ) async {
    final allContacts = await dbHelper.getAllContacts();
    emit(state.copyWith(contactModel: allContacts));
  }

  Future<void> _addContactEvent(
    AddContactEvent event,
    Emitter<ContactState> emit,
  ) async {
    //add contact
    await dbHelper.addContact(event.contactModel);
    //refresh contact data
    final initialContacts = await dbHelper.getAllContacts();
    emit(state.copyWith(contactModel: initialContacts));
  }

  Future<void> _updateContactEvent(
    UpdateContactEvent event,
    Emitter<ContactState> emit,
  ) async {
    //update contact
    await dbHelper.updateContact(event.contactModel);
    final updatedContacts = await dbHelper.getAllContacts();

    emit(state.copyWith(contactModel: updatedContacts));
  }

  Future<void> _deleteContactEvent(
    DeleteContactEvent event,
    Emitter<ContactState> emit,
  ) async {
    //delete contact
    await dbHelper.deleteContact(event.contactModel);

    final updatedContacts = await dbHelper.getAllContacts();
    emit(state.copyWith(contactModel: updatedContacts));
  }

  Future<void> _toggleFavoriteEvent(
    ToggleFavoriteEvent event,
    Emitter<ContactState> emit,
  ) async {
    await dbHelper.toggleFavorite(event.contactModel);

    final updatedContacts = await dbHelper.getAllContacts();
    emit(state.copyWith(contactModel: updatedContacts));
  }
}
