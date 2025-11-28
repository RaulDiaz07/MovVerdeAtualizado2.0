import '../database.dart';

class AdmTable extends SupabaseTable<AdmRow> {
  @override
  String get tableName => 'ADM';

  @override
  AdmRow createRow(Map<String, dynamic> data) => AdmRow(data);
}

class AdmRow extends SupabaseDataRow {
  AdmRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AdmTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String get nome => getField<String>('Nome')!;
  set nome(String value) => setField<String>('Nome', value);

  String get senha => getField<String>('Senha')!;
  set senha(String value) => setField<String>('Senha', value);

  String? get email => getField<String>('Email');
  set email(String? value) => setField<String>('Email', value);
}
