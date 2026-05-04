// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pago_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetPagoModelCollection on Isar {
  IsarCollection<PagoModel> get pagoModels => this.collection();
}

const PagoModelSchema = CollectionSchema(
  name: r'PagoModel',
  id: 9038184576813966173,
  properties: {
    r'diasRetraso': PropertySchema(
      id: 0,
      name: r'diasRetraso',
      type: IsarType.long,
    ),
    r'fechaPago': PropertySchema(
      id: 1,
      name: r'fechaPago',
      type: IsarType.dateTime,
    ),
    r'idPrestamo': PropertySchema(
      id: 2,
      name: r'idPrestamo',
      type: IsarType.long,
    ),
    r'montoPagado': PropertySchema(
      id: 3,
      name: r'montoPagado',
      type: IsarType.double,
    )
  },
  estimateSize: _pagoModelEstimateSize,
  serialize: _pagoModelSerialize,
  deserialize: _pagoModelDeserialize,
  deserializeProp: _pagoModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _pagoModelGetId,
  getLinks: _pagoModelGetLinks,
  attach: _pagoModelAttach,
  version: '3.1.0+1',
);

int _pagoModelEstimateSize(
  PagoModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _pagoModelSerialize(
  PagoModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.diasRetraso);
  writer.writeDateTime(offsets[1], object.fechaPago);
  writer.writeLong(offsets[2], object.idPrestamo);
  writer.writeDouble(offsets[3], object.montoPagado);
}

PagoModel _pagoModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PagoModel();
  object.diasRetraso = reader.readLong(offsets[0]);
  object.fechaPago = reader.readDateTime(offsets[1]);
  object.id = id;
  object.idPrestamo = reader.readLong(offsets[2]);
  object.montoPagado = reader.readDouble(offsets[3]);
  return object;
}

P _pagoModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    case 2:
      return (reader.readLong(offset)) as P;
    case 3:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _pagoModelGetId(PagoModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _pagoModelGetLinks(PagoModel object) {
  return [];
}

void _pagoModelAttach(IsarCollection<dynamic> col, Id id, PagoModel object) {
  object.id = id;
}

extension PagoModelQueryWhereSort
    on QueryBuilder<PagoModel, PagoModel, QWhere> {
  QueryBuilder<PagoModel, PagoModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension PagoModelQueryWhere
    on QueryBuilder<PagoModel, PagoModel, QWhereClause> {
  QueryBuilder<PagoModel, PagoModel, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<PagoModel, PagoModel, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterWhereClause> idBetween(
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

extension PagoModelQueryFilter
    on QueryBuilder<PagoModel, PagoModel, QFilterCondition> {
  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition> diasRetrasoEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'diasRetraso',
        value: value,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition>
      diasRetrasoGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'diasRetraso',
        value: value,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition> diasRetrasoLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'diasRetraso',
        value: value,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition> diasRetrasoBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'diasRetraso',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition> fechaPagoEqualTo(
      DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'fechaPago',
        value: value,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition>
      fechaPagoGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'fechaPago',
        value: value,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition> fechaPagoLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'fechaPago',
        value: value,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition> fechaPagoBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'fechaPago',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition> idBetween(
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

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition> idPrestamoEqualTo(
      int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'idPrestamo',
        value: value,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition>
      idPrestamoGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'idPrestamo',
        value: value,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition> idPrestamoLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'idPrestamo',
        value: value,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition> idPrestamoBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'idPrestamo',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition> montoPagadoEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'montoPagado',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition>
      montoPagadoGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'montoPagado',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition> montoPagadoLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'montoPagado',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterFilterCondition> montoPagadoBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'montoPagado',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension PagoModelQueryObject
    on QueryBuilder<PagoModel, PagoModel, QFilterCondition> {}

extension PagoModelQueryLinks
    on QueryBuilder<PagoModel, PagoModel, QFilterCondition> {}

extension PagoModelQuerySortBy on QueryBuilder<PagoModel, PagoModel, QSortBy> {
  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> sortByDiasRetraso() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'diasRetraso', Sort.asc);
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> sortByDiasRetrasoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'diasRetraso', Sort.desc);
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> sortByFechaPago() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaPago', Sort.asc);
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> sortByFechaPagoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaPago', Sort.desc);
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> sortByIdPrestamo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'idPrestamo', Sort.asc);
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> sortByIdPrestamoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'idPrestamo', Sort.desc);
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> sortByMontoPagado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'montoPagado', Sort.asc);
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> sortByMontoPagadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'montoPagado', Sort.desc);
    });
  }
}

extension PagoModelQuerySortThenBy
    on QueryBuilder<PagoModel, PagoModel, QSortThenBy> {
  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> thenByDiasRetraso() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'diasRetraso', Sort.asc);
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> thenByDiasRetrasoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'diasRetraso', Sort.desc);
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> thenByFechaPago() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaPago', Sort.asc);
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> thenByFechaPagoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'fechaPago', Sort.desc);
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> thenByIdPrestamo() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'idPrestamo', Sort.asc);
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> thenByIdPrestamoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'idPrestamo', Sort.desc);
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> thenByMontoPagado() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'montoPagado', Sort.asc);
    });
  }

  QueryBuilder<PagoModel, PagoModel, QAfterSortBy> thenByMontoPagadoDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'montoPagado', Sort.desc);
    });
  }
}

extension PagoModelQueryWhereDistinct
    on QueryBuilder<PagoModel, PagoModel, QDistinct> {
  QueryBuilder<PagoModel, PagoModel, QDistinct> distinctByDiasRetraso() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'diasRetraso');
    });
  }

  QueryBuilder<PagoModel, PagoModel, QDistinct> distinctByFechaPago() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'fechaPago');
    });
  }

  QueryBuilder<PagoModel, PagoModel, QDistinct> distinctByIdPrestamo() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'idPrestamo');
    });
  }

  QueryBuilder<PagoModel, PagoModel, QDistinct> distinctByMontoPagado() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'montoPagado');
    });
  }
}

extension PagoModelQueryProperty
    on QueryBuilder<PagoModel, PagoModel, QQueryProperty> {
  QueryBuilder<PagoModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<PagoModel, int, QQueryOperations> diasRetrasoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'diasRetraso');
    });
  }

  QueryBuilder<PagoModel, DateTime, QQueryOperations> fechaPagoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'fechaPago');
    });
  }

  QueryBuilder<PagoModel, int, QQueryOperations> idPrestamoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'idPrestamo');
    });
  }

  QueryBuilder<PagoModel, double, QQueryOperations> montoPagadoProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'montoPagado');
    });
  }
}
