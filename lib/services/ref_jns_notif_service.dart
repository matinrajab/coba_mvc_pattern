import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:coba_mvc_pattern/models/ref_jns_notif.dart';

class RefJnsNotifService {
  static const String base =
      'http://10.0.2.2:8080/api-spring-tomcat/ref-jns-notif';

  Future<List<RefJnsNotif>> fetchAll() async {
    final resp = await http.get(Uri.parse(base));
    if (resp.statusCode == 200) {
      final List<dynamic> data = jsonDecode(resp.body);
      return data
          .map((e) => RefJnsNotif.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load list: ${resp.statusCode}');
    }
  }

  Future<void> create(RefJnsNotif item) async {
    final resp = await http.post(
      Uri.parse(base),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(item.toJson()),
    );
    if (resp.statusCode != 200 && resp.statusCode != 201) {
      throw Exception('Create failed: ${resp.statusCode} - ${resp.body}');
    }
  }

  Future<void> update(int id, RefJnsNotif item) async {
    final resp = await http.put(
      Uri.parse('$base/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(item.toJson()),
    );
    if (resp.statusCode != 200) {
      throw Exception('Update failed: ${resp.statusCode} - ${resp.body}');
    }
  }

  Future<void> delete(int id) async {
    final resp = await http.delete(Uri.parse('$base/$id'));
    if (resp.statusCode != 200 && resp.statusCode != 204) {
      throw Exception('Delete failed: ${resp.statusCode} - ${resp.body}');
    }
  }
}
