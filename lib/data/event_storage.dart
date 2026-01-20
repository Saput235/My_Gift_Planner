import 'package:flutter/material.dart';
import '../models/event.dart';

class EventStorage {
  static ValueNotifier<List<EventModel>> events =
      ValueNotifier<List<EventModel>>([]);

  static void addEvent(EventModel event) {
    events.value = [...events.value, event];
  }
}
