// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'game_state.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetGameStateCollection on Isar {
  IsarCollection<GameState> get gameStates => this.collection();
}

const GameStateSchema = CollectionSchema(
  name: r'GameState',
  id: -26699801819303440,
  properties: {
    r'currentScriptNodeId': PropertySchema(
      id: 0,
      name: r'currentScriptNodeId',
      type: IsarType.string,
    ),
    r'inventoryIds': PropertySchema(
      id: 1,
      name: r'inventoryIds',
      type: IsarType.stringList,
    ),
    r'isTyping': PropertySchema(
      id: 2,
      name: r'isTyping',
      type: IsarType.bool,
    ),
    r'lastActiveTime': PropertySchema(
      id: 3,
      name: r'lastActiveTime',
      type: IsarType.dateTime,
    ),
    r'unlockedMomentIds': PropertySchema(
      id: 4,
      name: r'unlockedMomentIds',
      type: IsarType.stringList,
    ),
    r'variablesJson': PropertySchema(
      id: 5,
      name: r'variablesJson',
      type: IsarType.string,
    ),
    r'waitResumeTime': PropertySchema(
      id: 6,
      name: r'waitResumeTime',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _gameStateEstimateSize,
  serialize: _gameStateSerialize,
  deserialize: _gameStateDeserialize,
  deserializeProp: _gameStateDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {},
  getId: _gameStateGetId,
  getLinks: _gameStateGetLinks,
  attach: _gameStateAttach,
  version: '3.1.0+1',
);

int _gameStateEstimateSize(
  GameState object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.currentScriptNodeId.length * 3;
  bytesCount += 3 + object.inventoryIds.length * 3;
  {
    for (var i = 0; i < object.inventoryIds.length; i++) {
      final value = object.inventoryIds[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.unlockedMomentIds.length * 3;
  {
    for (var i = 0; i < object.unlockedMomentIds.length; i++) {
      final value = object.unlockedMomentIds[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.variablesJson.length * 3;
  return bytesCount;
}

void _gameStateSerialize(
  GameState object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.currentScriptNodeId);
  writer.writeStringList(offsets[1], object.inventoryIds);
  writer.writeBool(offsets[2], object.isTyping);
  writer.writeDateTime(offsets[3], object.lastActiveTime);
  writer.writeStringList(offsets[4], object.unlockedMomentIds);
  writer.writeString(offsets[5], object.variablesJson);
  writer.writeDateTime(offsets[6], object.waitResumeTime);
}

GameState _gameStateDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = GameState();
  object.currentScriptNodeId = reader.readString(offsets[0]);
  object.id = id;
  object.inventoryIds = reader.readStringList(offsets[1]) ?? [];
  object.isTyping = reader.readBool(offsets[2]);
  object.lastActiveTime = reader.readDateTime(offsets[3]);
  object.unlockedMomentIds = reader.readStringList(offsets[4]) ?? [];
  object.variablesJson = reader.readString(offsets[5]);
  object.waitResumeTime = reader.readDateTimeOrNull(offsets[6]);
  return object;
}

P _gameStateDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readStringList(offset) ?? []) as P;
    case 2:
      return (reader.readBool(offset)) as P;
    case 3:
      return (reader.readDateTime(offset)) as P;
    case 4:
      return (reader.readStringList(offset) ?? []) as P;
    case 5:
      return (reader.readString(offset)) as P;
    case 6:
      return (reader.readDateTimeOrNull(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _gameStateGetId(GameState object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _gameStateGetLinks(GameState object) {
  return [];
}

void _gameStateAttach(IsarCollection<dynamic> col, Id id, GameState object) {
  object.id = id;
}

extension GameStateQueryWhereSort
    on QueryBuilder<GameState, GameState, QWhere> {
  QueryBuilder<GameState, GameState, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension GameStateQueryWhere
    on QueryBuilder<GameState, GameState, QWhereClause> {
  QueryBuilder<GameState, GameState, QAfterWhereClause> idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterWhereClause> idNotEqualTo(Id id) {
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

  QueryBuilder<GameState, GameState, QAfterWhereClause> idGreaterThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<GameState, GameState, QAfterWhereClause> idLessThan(Id id,
      {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<GameState, GameState, QAfterWhereClause> idBetween(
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

extension GameStateQueryFilter
    on QueryBuilder<GameState, GameState, QFilterCondition> {
  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      currentScriptNodeIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'currentScriptNodeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      currentScriptNodeIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'currentScriptNodeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      currentScriptNodeIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'currentScriptNodeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      currentScriptNodeIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'currentScriptNodeId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      currentScriptNodeIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'currentScriptNodeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      currentScriptNodeIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'currentScriptNodeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      currentScriptNodeIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'currentScriptNodeId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      currentScriptNodeIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'currentScriptNodeId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      currentScriptNodeIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'currentScriptNodeId',
        value: '',
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      currentScriptNodeIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'currentScriptNodeId',
        value: '',
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition> idEqualTo(
      Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition> idGreaterThan(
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

  QueryBuilder<GameState, GameState, QAfterFilterCondition> idLessThan(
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

  QueryBuilder<GameState, GameState, QAfterFilterCondition> idBetween(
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

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      inventoryIdsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'inventoryIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      inventoryIdsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'inventoryIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      inventoryIdsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'inventoryIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      inventoryIdsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'inventoryIds',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      inventoryIdsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'inventoryIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      inventoryIdsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'inventoryIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      inventoryIdsElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'inventoryIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      inventoryIdsElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'inventoryIds',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      inventoryIdsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'inventoryIds',
        value: '',
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      inventoryIdsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'inventoryIds',
        value: '',
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      inventoryIdsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'inventoryIds',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      inventoryIdsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'inventoryIds',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      inventoryIdsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'inventoryIds',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      inventoryIdsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'inventoryIds',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      inventoryIdsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'inventoryIds',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      inventoryIdsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'inventoryIds',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition> isTypingEqualTo(
      bool value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'isTyping',
        value: value,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      lastActiveTimeEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'lastActiveTime',
        value: value,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      lastActiveTimeGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'lastActiveTime',
        value: value,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      lastActiveTimeLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'lastActiveTime',
        value: value,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      lastActiveTimeBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'lastActiveTime',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      unlockedMomentIdsElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'unlockedMomentIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      unlockedMomentIdsElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'unlockedMomentIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      unlockedMomentIdsElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'unlockedMomentIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      unlockedMomentIdsElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'unlockedMomentIds',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      unlockedMomentIdsElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'unlockedMomentIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      unlockedMomentIdsElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'unlockedMomentIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      unlockedMomentIdsElementContains(String value,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'unlockedMomentIds',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      unlockedMomentIdsElementMatches(String pattern,
          {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'unlockedMomentIds',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      unlockedMomentIdsElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'unlockedMomentIds',
        value: '',
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      unlockedMomentIdsElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'unlockedMomentIds',
        value: '',
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      unlockedMomentIdsLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'unlockedMomentIds',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      unlockedMomentIdsIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'unlockedMomentIds',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      unlockedMomentIdsIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'unlockedMomentIds',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      unlockedMomentIdsLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'unlockedMomentIds',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      unlockedMomentIdsLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'unlockedMomentIds',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      unlockedMomentIdsLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'unlockedMomentIds',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      variablesJsonEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'variablesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      variablesJsonGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'variablesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      variablesJsonLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'variablesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      variablesJsonBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'variablesJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      variablesJsonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'variablesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      variablesJsonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'variablesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      variablesJsonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'variablesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      variablesJsonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'variablesJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      variablesJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'variablesJson',
        value: '',
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      variablesJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'variablesJson',
        value: '',
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      waitResumeTimeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'waitResumeTime',
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      waitResumeTimeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'waitResumeTime',
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      waitResumeTimeEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'waitResumeTime',
        value: value,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      waitResumeTimeGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'waitResumeTime',
        value: value,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      waitResumeTimeLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'waitResumeTime',
        value: value,
      ));
    });
  }

  QueryBuilder<GameState, GameState, QAfterFilterCondition>
      waitResumeTimeBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'waitResumeTime',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension GameStateQueryObject
    on QueryBuilder<GameState, GameState, QFilterCondition> {}

extension GameStateQueryLinks
    on QueryBuilder<GameState, GameState, QFilterCondition> {}

extension GameStateQuerySortBy on QueryBuilder<GameState, GameState, QSortBy> {
  QueryBuilder<GameState, GameState, QAfterSortBy> sortByCurrentScriptNodeId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentScriptNodeId', Sort.asc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy>
      sortByCurrentScriptNodeIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentScriptNodeId', Sort.desc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> sortByIsTyping() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isTyping', Sort.asc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> sortByIsTypingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isTyping', Sort.desc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> sortByLastActiveTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastActiveTime', Sort.asc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> sortByLastActiveTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastActiveTime', Sort.desc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> sortByVariablesJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'variablesJson', Sort.asc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> sortByVariablesJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'variablesJson', Sort.desc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> sortByWaitResumeTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waitResumeTime', Sort.asc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> sortByWaitResumeTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waitResumeTime', Sort.desc);
    });
  }
}

extension GameStateQuerySortThenBy
    on QueryBuilder<GameState, GameState, QSortThenBy> {
  QueryBuilder<GameState, GameState, QAfterSortBy> thenByCurrentScriptNodeId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentScriptNodeId', Sort.asc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy>
      thenByCurrentScriptNodeIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'currentScriptNodeId', Sort.desc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> thenByIsTyping() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isTyping', Sort.asc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> thenByIsTypingDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'isTyping', Sort.desc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> thenByLastActiveTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastActiveTime', Sort.asc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> thenByLastActiveTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'lastActiveTime', Sort.desc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> thenByVariablesJson() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'variablesJson', Sort.asc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> thenByVariablesJsonDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'variablesJson', Sort.desc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> thenByWaitResumeTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waitResumeTime', Sort.asc);
    });
  }

  QueryBuilder<GameState, GameState, QAfterSortBy> thenByWaitResumeTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'waitResumeTime', Sort.desc);
    });
  }
}

extension GameStateQueryWhereDistinct
    on QueryBuilder<GameState, GameState, QDistinct> {
  QueryBuilder<GameState, GameState, QDistinct> distinctByCurrentScriptNodeId(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'currentScriptNodeId',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GameState, GameState, QDistinct> distinctByInventoryIds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'inventoryIds');
    });
  }

  QueryBuilder<GameState, GameState, QDistinct> distinctByIsTyping() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'isTyping');
    });
  }

  QueryBuilder<GameState, GameState, QDistinct> distinctByLastActiveTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'lastActiveTime');
    });
  }

  QueryBuilder<GameState, GameState, QDistinct> distinctByUnlockedMomentIds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'unlockedMomentIds');
    });
  }

  QueryBuilder<GameState, GameState, QDistinct> distinctByVariablesJson(
      {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'variablesJson',
          caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<GameState, GameState, QDistinct> distinctByWaitResumeTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'waitResumeTime');
    });
  }
}

extension GameStateQueryProperty
    on QueryBuilder<GameState, GameState, QQueryProperty> {
  QueryBuilder<GameState, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<GameState, String, QQueryOperations>
      currentScriptNodeIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'currentScriptNodeId');
    });
  }

  QueryBuilder<GameState, List<String>, QQueryOperations>
      inventoryIdsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'inventoryIds');
    });
  }

  QueryBuilder<GameState, bool, QQueryOperations> isTypingProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'isTyping');
    });
  }

  QueryBuilder<GameState, DateTime, QQueryOperations> lastActiveTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'lastActiveTime');
    });
  }

  QueryBuilder<GameState, List<String>, QQueryOperations>
      unlockedMomentIdsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'unlockedMomentIds');
    });
  }

  QueryBuilder<GameState, String, QQueryOperations> variablesJsonProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'variablesJson');
    });
  }

  QueryBuilder<GameState, DateTime?, QQueryOperations>
      waitResumeTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'waitResumeTime');
    });
  }
}
