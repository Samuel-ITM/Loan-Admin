// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prestamo_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetPrestamoModelCollection on Isar {
  IsarCollection<PrestamoModel> get prestamoModels => this.collection();
}

const PrestamoModelSchema = CollectionSchema(
  name: r'PrestamoModel',
  id: 4861573030690225629,
  properties: {
    r'estado': PropertySchema(
      id: 0,
      name: r'estado',
      type: IsarType.string,
    ),
    r'fechaInicio': PropertySchema(
      id: 1,
      name: r'fechaInicio',
      type: IsarType.dateTime,
    ),
    r'frecuenciaPago': PropertySchema(
      id: 2,
      name: r'frecuenciaPago',
      type: IsarType.string,
    ),
    r'idCliente': PropertySchema(
      id: 3,
      name: r'idCliente',
      type: IsarType.long,
    ),
    r'montoOriginal': PropertySchema(
      id: 4,
      name: r'montoOriginal',
      type: IsarType.double,
    ),
    r'saldoPendiente': PropertySchema(
      id: 5,
      name: r'saldoPendiente',
      type: IsarType.double,
    ),
    r'tasaInteres': PropertySchema(
      id: 6,
      name: r'tasaInteres',
      type: IsarType.double,
    )
  },
  estimateSize: _prestamoModelEstimateSize,
  serialize: _prestamoModelSerialize,
  deserialize: _prestamoModelDeserialize,
  deserializeProp: _prestamoModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _prestamoModelGetId,
  getLinks: _prestamoModelGetLinks,
  attach: _prestamoModelAttach,
  version: '3.1.0+1',
);

int _prestamoModelEstimateSize(
  PrestamoModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.estado.length * 3;
  bytesCount += 3 + object.frecuenciaPago.length * 3;
  return bytesCount;
}

void _prestamoModelSerialize(
  PrestamoModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.estado);
  writer.writeDateTime(offsets[1], object.fechaInicio);
  writer.writeString(offsets[2], object.frecuenciaPago);
  writer.writeLong(offsets[3], object.idCliente);
  writer.writeDouble(offsets[4], object.montoOriginal);
  writer.writeDouble(offsets[5], object.saldoPendiente);
  writer.writeDouble(offsets[6], object.tasaInteres);
}

PrestamoModel _prestamoModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PrestamoModel();
  object.estado = reader.readString(offsets[0]);
  object.fechaInicio = reader.readDateTime(offsets[1]);
  object.frecuenciaPago = reader.readString(offsets[2]);
  object.id = id;
  object.idCliente = reader.readLong(offsets[3]);
  object.montoOriginal = reader.readDouble(offsets[4]);
  object.saldoPendiente = reader.readDouble(offsets[5]);
  object.tasaInteres = reader.readDouble(offsets[6]);
  return object;
}

P _prestamoModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readString(offset)) as P;
    case 3:
      return (reader.readLong(offset)) as P;
    case 4:
      return (reader.readDouble(offset)) as P;
    case 5:
      return (reader.readDouble(offset)) as P;
    case 6:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _prestamoModelGetId(PrestamoModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _prestamoModelGetLinks(PrestamoModel object) {
  return [];
}

void _prestamoModelAttach(
    IsarCollection<dynamic> col, Id id, PrestamoModel object) {
  object.id = id;
}

extension PrestamoModelQueryWhereSort
    on QueryBuilder<PrestamoModel, PrestamoModel, QWhere> {
  QueryBuilder<PrestamoModel, PrestamoModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension PrestamoModelQueryWhere
    on QueryBuilder<PrestamoModel, PrestamoModel, QWhereClause> {
  QueryBuilder<PrestamoModel, PrestamoModel, QAfterWhereClause> idEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterWhereClause> idNotEqualTo(
      Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterWhereClause> idGreaterThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterWhereClause> idLessThan(
      Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterWhereClause> idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension PrestamoModelQueryFilter
    on QueryBuilder<PrestamoModel, PrestamoModel, QFilterCondition> {
  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      estadoEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'estado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      estadoGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'estado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      estadoLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'estado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      estadoBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'estado',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      estadoStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'estado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      estadoEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'estado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      estadoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'estado',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      estadoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'estado',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      estadoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'estado',
        value: '',
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      estadoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'estado',
        value: '',
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      fechaInicioEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaInicio',
        value: value,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      fechaInicioGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fechaInicio',
        value: value,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      fechaInicioLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fechaInicio',
        value: value,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      fechaInicioBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fechaInicio',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      frecuenciaPagoEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'frecuenciaPago',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      frecuenciaPagoGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'frecuenciaPago',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      frecuenciaPagoLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'frecuenciaPago',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      frecuenciaPagoBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'frecuenciaPago',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      frecuenciaPagoStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'frecuenciaPago',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      frecuenciaPagoEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'frecuenciaPago',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      frecuenciaPagoContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'frecuenciaPago',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      frecuenciaPagoMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'frecuenciaPago',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      frecuenciaPagoIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'frecuenciaPago',
        value: '',
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      frecuenciaPagoIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'frecuenciaPago',
        value: '',
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition> idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition> idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      idClienteEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'idCliente',
        value: value,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      idClienteGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'idCliente',
        value: value,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      idClienteLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'idCliente',
        value: value,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      idClienteBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'idCliente',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      montoOriginalEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'montoOriginal',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      montoOriginalGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'montoOriginal',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      montoOriginalLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'montoOriginal',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      montoOriginalBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'montoOriginal',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      saldoPendienteEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'saldoPendiente',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      saldoPendienteGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'saldoPendiente',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      saldoPendienteLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'saldoPendiente',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      saldoPendienteBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'saldoPendiente',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      tasaInteresEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'tasaInteres',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      tasaInteresGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'tasaInteres',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      tasaInteresLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'tasaInteres',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterFilterCondition>
      tasaInteresBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'tasaInteres',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension PrestamoModelQueryObject
    on QueryBuilder<PrestamoModel, PrestamoModel, QFilterCondition> {}

extension PrestamoModelQueryLinks
    on QueryBuilder<PrestamoModel, PrestamoModel, QFilterCondition> {}

extension PrestamoModelQuerySortBy
    on QueryBuilder<PrestamoModel, PrestamoModel, QSortBy> {
  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy> sortByEstado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estado', Sort.asc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy> sortByEstadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estado', Sort.desc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy> sortByFechaInicio() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaInicio', Sort.asc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      sortByFechaInicioDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaInicio', Sort.desc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      sortByFrecuenciaPago() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'frecuenciaPago', Sort.asc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      sortByFrecuenciaPagoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'frecuenciaPago', Sort.desc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy> sortByIdCliente() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'idCliente', Sort.asc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      sortByIdClienteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'idCliente', Sort.desc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      sortByMontoOriginal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'montoOriginal', Sort.asc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      sortByMontoOriginalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'montoOriginal', Sort.desc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      sortBySaldoPendiente() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'saldoPendiente', Sort.asc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      sortBySaldoPendienteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'saldoPendiente', Sort.desc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy> sortByTasaInteres() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tasaInteres', Sort.asc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      sortByTasaInteresDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tasaInteres', Sort.desc);
    });
  }
}

extension PrestamoModelQuerySortThenBy
    on QueryBuilder<PrestamoModel, PrestamoModel, QSortThenBy> {
  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy> thenByEstado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estado', Sort.asc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy> thenByEstadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'estado', Sort.desc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy> thenByFechaInicio() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaInicio', Sort.asc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      thenByFechaInicioDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaInicio', Sort.desc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      thenByFrecuenciaPago() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'frecuenciaPago', Sort.asc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      thenByFrecuenciaPagoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'frecuenciaPago', Sort.desc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy> thenByIdCliente() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'idCliente', Sort.asc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      thenByIdClienteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'idCliente', Sort.desc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      thenByMontoOriginal() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'montoOriginal', Sort.asc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      thenByMontoOriginalDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'montoOriginal', Sort.desc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      thenBySaldoPendiente() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'saldoPendiente', Sort.asc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      thenBySaldoPendienteDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'saldoPendiente', Sort.desc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy> thenByTasaInteres() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tasaInteres', Sort.asc);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QAfterSortBy>
      thenByTasaInteresDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'tasaInteres', Sort.desc);
    });
  }
}

extension PrestamoModelQueryWhereDistinct
    on QueryBuilder<PrestamoModel, PrestamoModel, QDistinct> {
  QueryBuilder<PrestamoModel, PrestamoModel, QDistinct> distinctByEstado(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'estado', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QDistinct>
      distinctByFechaInicio() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaInicio');
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QDistinct>
      distinctByFrecuenciaPago({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'frecuenciaPago',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QDistinct> distinctByIdCliente() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'idCliente');
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QDistinct>
      distinctByMontoOriginal() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'montoOriginal');
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QDistinct>
      distinctBySaldoPendiente() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'saldoPendiente');
    });
  }

  QueryBuilder<PrestamoModel, PrestamoModel, QDistinct>
      distinctByTasaInteres() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'tasaInteres');
    });
  }
}

extension PrestamoModelQueryProperty
    on QueryBuilder<PrestamoModel, PrestamoModel, QQueryProperty> {
  QueryBuilder<PrestamoModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PrestamoModel, String, QQueryOperations> estadoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'estado');
    });
  }

  QueryBuilder<PrestamoModel, DateTime, QQueryOperations>
      fechaInicioProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaInicio');
    });
  }

  QueryBuilder<PrestamoModel, String, QQueryOperations>
      frecuenciaPagoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'frecuenciaPago');
    });
  }

  QueryBuilder<PrestamoModel, int, QQueryOperations> idClienteProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'idCliente');
    });
  }

  QueryBuilder<PrestamoModel, double, QQueryOperations>
      montoOriginalProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'montoOriginal');
    });
  }

  QueryBuilder<PrestamoModel, double, QQueryOperations>
      saldoPendienteProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'saldoPendiente');
    });
  }

  QueryBuilder<PrestamoModel, double, QQueryOperations> tasaInteresProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'tasaInteres');
    });
  }
}
