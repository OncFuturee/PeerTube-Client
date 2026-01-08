// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'collaborator_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Collaborator _$CollaboratorFromJson(Map<String, dynamic> json) => Collaborator(
  id: (json['id'] as num).toInt(),
  account: Account.fromJson(json['account'] as Map<String, dynamic>),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
  createdAt: DateTime.parse(json['createdAt'] as String),
  state: Collaborator._stateFromJson(json['state'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CollaboratorToJson(Collaborator instance) =>
    <String, dynamic>{
      'id': instance.id,
      'account': instance.account,
      'updatedAt': instance.updatedAt.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'state': Collaborator._stateToJson(instance.state),
    };
