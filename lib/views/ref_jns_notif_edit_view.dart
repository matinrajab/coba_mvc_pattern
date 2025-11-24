import 'dart:async';
import 'package:coba_mvc_pattern/controllers/ref_jns_notif_edit_ctrl.dart';
import 'package:coba_mvc_pattern/models/ref_jns_notif.dart';
import 'package:flutter/material.dart';
import 'package:mvc_pattern/mvc_pattern.dart';

class RefJnsNotifEditView extends StatefulWidget {
  final RefJnsNotif? item;
  RefJnsNotifEditView({this.item});

  @override
  RefJnsNotifEditViewState createState() => RefJnsNotifEditViewState();
}

class RefJnsNotifEditViewState extends StateMVC<RefJnsNotifEditView> {
  late RefJnsNotifEditCtrl con;
  final _formKey = GlobalKey<FormState>();

  TextEditingController ketController = TextEditingController();

  RefJnsNotifEditViewState() : super(RefJnsNotifEditCtrl()) {
    this.con = controller as RefJnsNotifEditCtrl;
  }

  @override
  void initState() {
    super.initState();
    this.con.context = context;
    Timer t = new Timer(const Duration(milliseconds: 100), () {
      con.view = this;
      if (widget.item != null) {
        ketController.text = widget.item!.ket ?? '';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    con.view = this;
    final isNew = widget.item == null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isNew ? 'Tambah RefJnsNotif' : 'Edit RefJnsNotif'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: ketController,
                decoration: InputDecoration(labelText: 'Ket'),
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Isi Ket';
                  return null;
                },
              ),
              SizedBox(height: 20),
              con.saving
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: () {
                        if (!_formKey.currentState!.validate()) return;
                        final item = RefJnsNotif(
                          kdJnsNotif: widget.item?.kdJnsNotif,
                          ket: ketController.text,
                        );
                        con.save(item, isNew: isNew);
                      },
                      child: Text('Simpan'),
                    ),
              if (con.error != null) ...[
                SizedBox(height: 12),
                Text(
                  'Error: ${con.error}',
                  style: TextStyle(color: Colors.red),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
