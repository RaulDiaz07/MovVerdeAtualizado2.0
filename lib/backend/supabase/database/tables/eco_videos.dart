import '../database.dart';

class EcoVideosTable extends SupabaseTable<EcoVideosRow> {
  @override
  String get tableName => 'EcoVideos';

  @override
  EcoVideosRow createRow(Map<String, dynamic> data) => EcoVideosRow(data);
}

class EcoVideosRow extends SupabaseDataRow {
  EcoVideosRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => EcoVideosTable();

  int get id => getField<int>('id')!;
  set id(int value) => setField<int>('id', value);

  String get titulo => getField<String>('Titulo')!;
  set titulo(String value) => setField<String>('Titulo', value);

  String? get descricao => getField<String>('Descrição');
  set descricao(String? value) => setField<String>('Descrição', value);

  String get url => getField<String>('URL')!;
  set url(String value) => setField<String>('URL', value);
}
