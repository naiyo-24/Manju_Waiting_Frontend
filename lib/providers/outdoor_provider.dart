import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../notifiers/outdoor_notifier.dart';

/// Global Riverpod provider exposing [OutdoorState].
final outdoorProvider = NotifierProvider<OutdoorNotifier, OutdoorState>(
  OutdoorNotifier.new,
);
