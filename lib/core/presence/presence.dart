import 'dart:async';

import 'package:chattr/features/auth/data/models/user_model.dart';
import 'package:flutter/widgets.dart';

/// Heartbeat is every 30s, so 90s means about three missed beats.
const Duration onlineTimeout = Duration(seconds: 90);

bool isUserOnline(UserModel? user) {
  final lastSeen = user?.lastSeen;
  if (user?.isOnLine != true || lastSeen == null) return false;
  return DateTime.now().difference(lastSeen).abs() < onlineTimeout;
}

/// Server times are UTC. Add the marker when the column has no time zone.
DateTime? parseServerTime(String? value) {
  if (value == null || value.isEmpty) return null;
  final hasZone = RegExp(r'(Z|[+-]\d\d(:?\d\d)?)$').hasMatch(value);
  return DateTime.tryParse(hasZone ? value : '${value}Z');
}

/// Rebuilds its child periodically so a stale "online" expires by itself.
class PresenceBuilder extends StatefulWidget {
  const PresenceBuilder({super.key, required this.user, required this.builder});

  final UserModel? user;
  final Widget Function(BuildContext context, bool isOnline) builder;

  @override
  State<PresenceBuilder> createState() => _PresenceBuilderState();
}

class _PresenceBuilderState extends State<PresenceBuilder> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 15), (_) {
      // Offline users can only come back through a data update.
      if (widget.user?.isOnLine == true) setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      widget.builder(context, isUserOnline(widget.user));
}
