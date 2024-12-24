abstract class DeleteReasonEvent {}

class FetchDeleteReasons extends DeleteReasonEvent {}

class SelectDeleteReason extends DeleteReasonEvent {
  final int reasonId;

  SelectDeleteReason(this.reasonId);
}

class DeselectDeleteReason extends DeleteReasonEvent {
  final int reasonId;

  DeselectDeleteReason(this.reasonId);
}