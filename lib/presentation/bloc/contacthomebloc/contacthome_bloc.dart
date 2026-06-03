 import 'package:contact_assignment_app/presentation/bloc/contacthomebloc/contacthome_event.dart';
import 'package:contact_assignment_app/presentation/bloc/contacthomebloc/contacthome_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ContacthomeBloc extends Bloc<ContacthomeEvent, ContacthomeState> {
  ContacthomeBloc() : super(ContacthomeState(selectedIndex: 0)) {
    on<ChangeIndexEvent>((event, emit) {
      emit(ContacthomeState(selectedIndex: event.selectedIndex));
    });
  }
}
