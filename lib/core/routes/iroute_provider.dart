import 'package:flutter/material.dart';

abstract class IRouteProvider {
  Map<String, WidgetBuilder> getRoutes();
}
