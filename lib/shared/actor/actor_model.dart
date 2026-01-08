import 'package:peertube/shared/actor/actor_image_model.dart';

abstract class Actor {
  int get id;
  String get url;
  String get name;
  String get displayName;
  String get host;
  List<ActorImage> get avatars;
}
