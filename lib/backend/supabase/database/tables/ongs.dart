import '../database.dart';

class OngsTable extends SupabaseTable<OngsRow> {
  @override
  String get tableName => 'Ongs';

  @override
  OngsRow createRow(Map<String, dynamic> data) => OngsRow(data);
}

class OngsRow extends SupabaseDataRow {
  OngsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => OngsTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String get nome => getField<String>('Nome')!;
  set nome(String value) => setField<String>('Nome', value);

  String? get descricao => getField<String>('Descricao');
  set descricao(String? value) => setField<String>('Descricao', value);

  String? get imagens => getField<String>('imagens');
  set imagens(String? value) => setField<String>('imagens', value);

  String? get email => getField<String>('Email');
  set email(String? value) => setField<String>('Email', value);

  String? get telefone => getField<String>('Telefone');
  set telefone(String? value) => setField<String>('Telefone', value);

  bool? get isActive => getField<bool>('IsActive');
  set isActive(bool? value) => setField<bool>('IsActive', value);
}
