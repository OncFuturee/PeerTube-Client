import 'package:json_annotation/json_annotation.dart';
import 'package:peertube/features/account/account.dart';

part 'collaborator_model.g.dart';

enum VideoChannelCollaboratorState {
  @JsonValue(1)
  pending(1, 'Pending'),

  @JsonValue(2)
  accepted(2, 'Accepted');

  final int id;
  final String label;

  const VideoChannelCollaboratorState(this.id, this.label);

  static VideoChannelCollaboratorState fromId(int id) {
    return VideoChannelCollaboratorState.values.firstWhere(
      (state) => state.id == id,
      orElse: () => throw ArgumentError('Invalid state id: $id'),
    );
  }
}

@JsonSerializable()
class Collaborator {
  final int id;

  final Account account;

  final DateTime updatedAt;

  final DateTime createdAt;

  @JsonKey(name: 'state', fromJson: _stateFromJson, toJson: _stateToJson)
  final VideoChannelCollaboratorState state;

  Collaborator({
    required this.id,
    required this.account,
    required this.updatedAt,
    required this.createdAt,
    required this.state,
  });

  factory Collaborator.fromJson(Map<String, dynamic> json) =>
      _$CollaboratorFromJson(json);

  Map<String, dynamic> toJson() => _$CollaboratorToJson(this);

  static VideoChannelCollaboratorState _stateFromJson(
    Map<String, dynamic> json,
  ) {
    return VideoChannelCollaboratorState.fromId(json['id'] as int);
  }

  static Map<String, dynamic> _stateToJson(
    VideoChannelCollaboratorState state,
  ) {
    return {'id': state.id, 'label': state.label};
  }
}
