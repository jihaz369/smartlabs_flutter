import 'package:flutter/material.dart';

/// Plugin interface for modular extensions.
abstract class SmartLabPlugin {
  String get id;
  String get name;
  String get version;
  String get description;
  IconData get icon;
  Color get accentColor;
  Widget buildMainPage(BuildContext context);
  Widget? buildSettingsPage(BuildContext context);
  void onInit();
  void onDispose();
}

/// Plugin manager for dynamic module loading.
class PluginManager {
  final List<SmartLabPlugin> _plugins = [];
  final Map<String, SmartLabPlugin> _pluginMap = {};

  List<SmartLabPlugin> get plugins => List.unmodifiable(_plugins);

  void register(SmartLabPlugin plugin) {
    if (_pluginMap.containsKey(plugin.id)) {
      throw Exception('Plugin ${plugin.id} already registered');
    }
    _pluginMap[plugin.id] = plugin;
    _plugins.add(plugin);
    plugin.onInit();
  }

  void unregister(String id) {
    final plugin = _pluginMap.remove(id);
    if (plugin != null) {
      _plugins.remove(plugin);
      plugin.onDispose();
    }
  }

  SmartLabPlugin? getPlugin(String id) => _pluginMap[id];

  bool hasPlugin(String id) => _pluginMap.containsKey(id);
}
