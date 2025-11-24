import 'package:coba_mvc_pattern/models/ref_jns_notif.dart';
import 'package:coba_mvc_pattern/services/ref_jns_notif_service.dart';
import 'package:coba_mvc_pattern/views/ref_jns_notif_edit_view.dart';
import 'package:mvc_pattern/mvc_pattern.dart';
import 'package:flutter/material.dart';

class RefJnsNotifEditCtrl extends ControllerMVC {
  late RefJnsNotifEditViewState _view;
  late BuildContext context;

  final RefJnsNotifService _api = RefJnsNotifService();
  bool saving = false;
  String? error;

  set view(RefJnsNotifEditViewState value) {
    _view = value;
  }

  void initial() {}

  Future<void> save(RefJnsNotif item, {bool isNew = false}) async {
    saving = true;
    _view.setState(() {});
    try {
      if (isNew) {
        await _api.create(item);
      } else {
        await _api.update(item.kdJnsNotif!, item);
      }
      error = null;
      Navigator.of(context).pop(true);
    } catch (e) {
      error = e.toString();
      _view.setState(() {});
    } finally {
      saving = false;
      _view.setState(() {});
    }
  }
}
