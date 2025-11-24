import 'package:coba_mvc_pattern/models/ref_jns_notif.dart';
import 'package:coba_mvc_pattern/services/ref_jns_notif_service.dart';
import 'package:coba_mvc_pattern/views/ref_jns_notif_edit_view.dart';
import 'package:coba_mvc_pattern/views/ref_jns_notif_view.dart';
import 'package:mvc_pattern/mvc_pattern.dart';
import 'package:flutter/material.dart';

class RefJnsNotifCtrl extends ControllerMVC {
  late RefJnsNotifViewState _view;
  late BuildContext context;

  final RefJnsNotifService _api = RefJnsNotifService();
  List<RefJnsNotif> items = [];
  bool loading = false;
  String? error;

  set view(RefJnsNotifViewState value) {
    _view = value;
  }

  void initial() {
    loadList();
  }

  Future<void> loadList() async {
    loading = true;
    _view.setState(() {});
    try {
      items = await _api.fetchAll();
      error = null;
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      _view.setState(() {});
    }
  }

  void deleteItem(int id) async {
    loading = true;
    _view.setState(() {});
    try {
      await _api.delete(id);
      await loadList();
    } catch (e) {
      error = e.toString();
      _view.setState(() {});
    } finally {
      loading = false;
      _view.setState(() {});
    }
  }

  void openEdit(RefJnsNotif? item) {
    Navigator.of(context)
        .push(
          MaterialPageRoute(builder: (_) => RefJnsNotifEditView(item: item)),
        )
        .then((value) {
          loadList();
        });
  }
}
