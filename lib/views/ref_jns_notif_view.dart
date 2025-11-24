import 'dart:async';
import 'package:coba_mvc_pattern/controllers/ref_jns_notif_ctrl.dart';
import 'package:coba_mvc_pattern/models/ref_jns_notif.dart';
import 'package:flutter/material.dart';
import 'package:mvc_pattern/mvc_pattern.dart';

class RefJnsNotifView extends StatefulWidget {
  @override
  RefJnsNotifViewState createState() => RefJnsNotifViewState();
}

class RefJnsNotifViewState extends StateMVC<RefJnsNotifView> {
  late RefJnsNotifCtrl con;
  RefJnsNotifViewState() : super(RefJnsNotifCtrl()) {
    this.con = controller as RefJnsNotifCtrl;
  }

  @override
  void initState() {
    super.initState();
    this.con.context = context;
    Timer t = new Timer(const Duration(milliseconds: 100), () {
      con.initial();
    });
  }

  @override
  Widget build(BuildContext context) {
    con.view = this;
    return Scaffold(
      appBar: AppBar(
        title: Text('RefJnsNotif List'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () => con.openEdit(null),
          ),
        ],
      ),
      body: SafeArea(
        child: con.loading
            ? Center(child: CircularProgressIndicator())
            : con.error != null
            ? Center(child: Text('Error: ${con.error}'))
            : ListView.builder(
                itemCount: con.items.length,
                itemBuilder: (ctx, i) {
                  final item = con.items[i];
                  return Card(
                    margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    child: ListTile(
                      title: Text(item.ket ?? ''),
                      subtitle: Text('ID: ${item.kdJnsNotif ?? '-'}'),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(Icons.edit),
                            onPressed: () {
                              con.openEdit(item);
                            },
                          ),
                          IconButton(
                            icon: Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              _confirmDelete(item);
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }

  void _confirmDelete(RefJnsNotif item) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Hapus'),
        content: Text('Hapus item "${item.ket}" ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              if (item.kdJnsNotif != null) con.deleteItem(item.kdJnsNotif!);
            },
            child: Text('Hapus'),
          ),
        ],
      ),
    );
  }
}
