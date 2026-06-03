sealed class ContacthomeEvent {}

class ChangeIndexEvent extends ContacthomeEvent {
  final int selectedIndex;

  ChangeIndexEvent({required this.selectedIndex});
}
