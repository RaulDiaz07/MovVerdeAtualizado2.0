import '../database.dart';

class LocaisReciclagemTable extends SupabaseTable<LocaisReciclagemRow> {
  @override
  String get tableName => 'locais_reciclagem';

  @override
  LocaisReciclagemRow createRow(Map<String, dynamic> data) =>
      LocaisReciclagemRow(data);
}

class LocaisReciclagemRow extends SupabaseDataRow {
  LocaisReciclagemRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => LocaisReciclagemTable();

  String get id => getField<String>('id')!;
  set id(String value) => setField<String>('id', value);

  String get nome => getField<String>('nome')!;
  set nome(String value) => setField<String>('nome', value);

  String get rua => getField<String>('rua')!;
  set rua(String value) => setField<String>('rua', value);

  String get bairro => getField<String>('bairro')!;
  set bairro(String value) => setField<String>('bairro', value);

  String get cidade => getField<String>('cidade')!;
  set cidade(String value) => setField<String>('cidade', value);

  String get estado => getField<String>('estado')!;
  set estado(String value) => setField<String>('estado', value);

  String get cep => getField<String>('cep')!;
  set cep(String value) => setField<String>('cep', value);

  String get coordenadas => getField<String>('Coordenadas')!;
  set coordenadas(String value) => setField<String>('Coordenadas', value);

  List<String> get materiaisAceitos =>
      getListField<String>('materiais_aceitos');
  set materiaisAceitos(List<String>? value) =>
      setListField<String>('materiais_aceitos', value);

  String? get descricao => getField<String>('descricao');
  set descricao(String? value) => setField<String>('descricao', value);

  DateTime? get criadoEm => getField<DateTime>('criado_em');
  set criadoEm(DateTime? value) => setField<DateTime>('criado_em', value);

  bool get isAtivo => getField<bool>('IsAtivo')!;
  set isAtivo(bool value) => setField<bool>('IsAtivo', value);

  String? get horarioFuncionamento => getField<String>('Horario_Funcionamento');
  set horarioFuncionamento(String? value) =>
      setField<String>('Horario_Funcionamento', value);

  List<String> get imagens => getListField<String>('imagens');
  set imagens(List<String>? value) => setListField<String>('imagens', value);
}
