// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'Database.dart';

// ignore_for_file: type=lint
class Courses extends Table with TableInfo<Courses, Course> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Courses(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _courseMeta = const VerificationMeta('course');
  late final GeneratedColumn<String> course = GeneratedColumn<String>(
    'course',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY',
  );
  static const VerificationMeta _dayCourseMeta = const VerificationMeta(
    'dayCourse',
  );
  late final GeneratedColumn<int> dayCourse = GeneratedColumn<int>(
    'day_course',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _priceMeta = const VerificationMeta('price');
  late final GeneratedColumn<double> price = GeneratedColumn<double>(
    'price',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _descreptionMeta = const VerificationMeta(
    'descreption',
  );
  late final GeneratedColumn<String> descreption = GeneratedColumn<String>(
    'descreption',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [course, dayCourse, price, descreption];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'courses';
  @override
  VerificationContext validateIntegrity(
    Insertable<Course> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('course')) {
      context.handle(
        _courseMeta,
        course.isAcceptableOrUnknown(data['course']!, _courseMeta),
      );
    } else if (isInserting) {
      context.missing(_courseMeta);
    }
    if (data.containsKey('day_course')) {
      context.handle(
        _dayCourseMeta,
        dayCourse.isAcceptableOrUnknown(data['day_course']!, _dayCourseMeta),
      );
    } else if (isInserting) {
      context.missing(_dayCourseMeta);
    }
    if (data.containsKey('price')) {
      context.handle(
        _priceMeta,
        price.isAcceptableOrUnknown(data['price']!, _priceMeta),
      );
    } else if (isInserting) {
      context.missing(_priceMeta);
    }
    if (data.containsKey('descreption')) {
      context.handle(
        _descreptionMeta,
        descreption.isAcceptableOrUnknown(
          data['descreption']!,
          _descreptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {course};
  @override
  Course map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Course(
      course: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course'],
      )!,
      dayCourse: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}day_course'],
      )!,
      price: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}price'],
      )!,
      descreption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descreption'],
      ),
    );
  }

  @override
  Courses createAlias(String alias) {
    return Courses(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class Course extends DataClass implements Insertable<Course> {
  final String course;
  final int dayCourse;

  /// عدد ايام الكورس
  final double price;

  /// سعر الكورس
  final String? descreption;
  const Course({
    required this.course,
    required this.dayCourse,
    required this.price,
    this.descreption,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['course'] = Variable<String>(course);
    map['day_course'] = Variable<int>(dayCourse);
    map['price'] = Variable<double>(price);
    if (!nullToAbsent || descreption != null) {
      map['descreption'] = Variable<String>(descreption);
    }
    return map;
  }

  CoursesCompanion toCompanion(bool nullToAbsent) {
    return CoursesCompanion(
      course: Value(course),
      dayCourse: Value(dayCourse),
      price: Value(price),
      descreption: descreption == null && nullToAbsent
          ? const Value.absent()
          : Value(descreption),
    );
  }

  factory Course.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Course(
      course: serializer.fromJson<String>(json['course']),
      dayCourse: serializer.fromJson<int>(json['day_course']),
      price: serializer.fromJson<double>(json['price']),
      descreption: serializer.fromJson<String?>(json['descreption']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'course': serializer.toJson<String>(course),
      'day_course': serializer.toJson<int>(dayCourse),
      'price': serializer.toJson<double>(price),
      'descreption': serializer.toJson<String?>(descreption),
    };
  }

  Course copyWith({
    String? course,
    int? dayCourse,
    double? price,
    Value<String?> descreption = const Value.absent(),
  }) => Course(
    course: course ?? this.course,
    dayCourse: dayCourse ?? this.dayCourse,
    price: price ?? this.price,
    descreption: descreption.present ? descreption.value : this.descreption,
  );
  Course copyWithCompanion(CoursesCompanion data) {
    return Course(
      course: data.course.present ? data.course.value : this.course,
      dayCourse: data.dayCourse.present ? data.dayCourse.value : this.dayCourse,
      price: data.price.present ? data.price.value : this.price,
      descreption: data.descreption.present
          ? data.descreption.value
          : this.descreption,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Course(')
          ..write('course: $course, ')
          ..write('dayCourse: $dayCourse, ')
          ..write('price: $price, ')
          ..write('descreption: $descreption')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(course, dayCourse, price, descreption);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Course &&
          other.course == this.course &&
          other.dayCourse == this.dayCourse &&
          other.price == this.price &&
          other.descreption == this.descreption);
}

class CoursesCompanion extends UpdateCompanion<Course> {
  final Value<String> course;
  final Value<int> dayCourse;
  final Value<double> price;
  final Value<String?> descreption;
  final Value<int> rowid;
  const CoursesCompanion({
    this.course = const Value.absent(),
    this.dayCourse = const Value.absent(),
    this.price = const Value.absent(),
    this.descreption = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CoursesCompanion.insert({
    required String course,
    required int dayCourse,
    required double price,
    this.descreption = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : course = Value(course),
       dayCourse = Value(dayCourse),
       price = Value(price);
  static Insertable<Course> custom({
    Expression<String>? course,
    Expression<int>? dayCourse,
    Expression<double>? price,
    Expression<String>? descreption,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (course != null) 'course': course,
      if (dayCourse != null) 'day_course': dayCourse,
      if (price != null) 'price': price,
      if (descreption != null) 'descreption': descreption,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CoursesCompanion copyWith({
    Value<String>? course,
    Value<int>? dayCourse,
    Value<double>? price,
    Value<String?>? descreption,
    Value<int>? rowid,
  }) {
    return CoursesCompanion(
      course: course ?? this.course,
      dayCourse: dayCourse ?? this.dayCourse,
      price: price ?? this.price,
      descreption: descreption ?? this.descreption,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (course.present) {
      map['course'] = Variable<String>(course.value);
    }
    if (dayCourse.present) {
      map['day_course'] = Variable<int>(dayCourse.value);
    }
    if (price.present) {
      map['price'] = Variable<double>(price.value);
    }
    if (descreption.present) {
      map['descreption'] = Variable<String>(descreption.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CoursesCompanion(')
          ..write('course: $course, ')
          ..write('dayCourse: $dayCourse, ')
          ..write('price: $price, ')
          ..write('descreption: $descreption, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Teachers extends Table with TableInfo<Teachers, Teacher> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Teachers(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _teacherIdMeta = const VerificationMeta(
    'teacherId',
  );
  late final GeneratedColumn<int> teacherId = GeneratedColumn<int>(
    'teacher_id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _passMeta = const VerificationMeta('pass');
  late final GeneratedColumn<String> pass = GeneratedColumn<String>(
    'pass',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _n1Meta = const VerificationMeta('n1');
  late final GeneratedColumn<String> n1 = GeneratedColumn<String>(
    'n1',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _n2Meta = const VerificationMeta('n2');
  late final GeneratedColumn<String> n2 = GeneratedColumn<String>(
    'n2',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _n3Meta = const VerificationMeta('n3');
  late final GeneratedColumn<String> n3 = GeneratedColumn<String>(
    'n3',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _n4Meta = const VerificationMeta('n4');
  late final GeneratedColumn<String> n4 = GeneratedColumn<String>(
    'n4',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _c1Meta = const VerificationMeta('c1');
  late final GeneratedColumn<String> c1 = GeneratedColumn<String>(
    'c1',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _s1Meta = const VerificationMeta('s1');
  late final GeneratedColumn<int> s1 = GeneratedColumn<int>(
    's1',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _c2Meta = const VerificationMeta('c2');
  late final GeneratedColumn<String> c2 = GeneratedColumn<String>(
    'c2',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _s2Meta = const VerificationMeta('s2');
  late final GeneratedColumn<int> s2 = GeneratedColumn<int>(
    's2',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _c3Meta = const VerificationMeta('c3');
  late final GeneratedColumn<String> c3 = GeneratedColumn<String>(
    'c3',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _s3Meta = const VerificationMeta('s3');
  late final GeneratedColumn<int> s3 = GeneratedColumn<int>(
    's3',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _c4Meta = const VerificationMeta('c4');
  late final GeneratedColumn<String> c4 = GeneratedColumn<String>(
    'c4',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _s4Meta = const VerificationMeta('s4');
  late final GeneratedColumn<int> s4 = GeneratedColumn<int>(
    's4',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _c5Meta = const VerificationMeta('c5');
  late final GeneratedColumn<String> c5 = GeneratedColumn<String>(
    'c5',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _s5Meta = const VerificationMeta('s5');
  late final GeneratedColumn<int> s5 = GeneratedColumn<int>(
    's5',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _c6Meta = const VerificationMeta('c6');
  late final GeneratedColumn<String> c6 = GeneratedColumn<String>(
    'c6',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _s6Meta = const VerificationMeta('s6');
  late final GeneratedColumn<int> s6 = GeneratedColumn<int>(
    's6',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _c7Meta = const VerificationMeta('c7');
  late final GeneratedColumn<String> c7 = GeneratedColumn<String>(
    'c7',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _s7Meta = const VerificationMeta('s7');
  late final GeneratedColumn<int> s7 = GeneratedColumn<int>(
    's7',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _c8Meta = const VerificationMeta('c8');
  late final GeneratedColumn<String> c8 = GeneratedColumn<String>(
    'c8',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _s8Meta = const VerificationMeta('s8');
  late final GeneratedColumn<int> s8 = GeneratedColumn<int>(
    's8',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    teacherId,
    username,
    pass,
    n1,
    n2,
    n3,
    n4,
    phoneNumber,
    email,
    c1,
    s1,
    c2,
    s2,
    c3,
    s3,
    c4,
    s4,
    c5,
    s5,
    c6,
    s6,
    c7,
    s7,
    c8,
    s8,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'teachers';
  @override
  VerificationContext validateIntegrity(
    Insertable<Teacher> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('teacher_id')) {
      context.handle(
        _teacherIdMeta,
        teacherId.isAcceptableOrUnknown(data['teacher_id']!, _teacherIdMeta),
      );
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    }
    if (data.containsKey('pass')) {
      context.handle(
        _passMeta,
        pass.isAcceptableOrUnknown(data['pass']!, _passMeta),
      );
    }
    if (data.containsKey('n1')) {
      context.handle(_n1Meta, n1.isAcceptableOrUnknown(data['n1']!, _n1Meta));
    } else if (isInserting) {
      context.missing(_n1Meta);
    }
    if (data.containsKey('n2')) {
      context.handle(_n2Meta, n2.isAcceptableOrUnknown(data['n2']!, _n2Meta));
    }
    if (data.containsKey('n3')) {
      context.handle(_n3Meta, n3.isAcceptableOrUnknown(data['n3']!, _n3Meta));
    }
    if (data.containsKey('n4')) {
      context.handle(_n4Meta, n4.isAcceptableOrUnknown(data['n4']!, _n4Meta));
    } else if (isInserting) {
      context.missing(_n4Meta);
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_phoneNumberMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('c1')) {
      context.handle(_c1Meta, c1.isAcceptableOrUnknown(data['c1']!, _c1Meta));
    }
    if (data.containsKey('s1')) {
      context.handle(_s1Meta, s1.isAcceptableOrUnknown(data['s1']!, _s1Meta));
    }
    if (data.containsKey('c2')) {
      context.handle(_c2Meta, c2.isAcceptableOrUnknown(data['c2']!, _c2Meta));
    }
    if (data.containsKey('s2')) {
      context.handle(_s2Meta, s2.isAcceptableOrUnknown(data['s2']!, _s2Meta));
    }
    if (data.containsKey('c3')) {
      context.handle(_c3Meta, c3.isAcceptableOrUnknown(data['c3']!, _c3Meta));
    }
    if (data.containsKey('s3')) {
      context.handle(_s3Meta, s3.isAcceptableOrUnknown(data['s3']!, _s3Meta));
    }
    if (data.containsKey('c4')) {
      context.handle(_c4Meta, c4.isAcceptableOrUnknown(data['c4']!, _c4Meta));
    }
    if (data.containsKey('s4')) {
      context.handle(_s4Meta, s4.isAcceptableOrUnknown(data['s4']!, _s4Meta));
    }
    if (data.containsKey('c5')) {
      context.handle(_c5Meta, c5.isAcceptableOrUnknown(data['c5']!, _c5Meta));
    }
    if (data.containsKey('s5')) {
      context.handle(_s5Meta, s5.isAcceptableOrUnknown(data['s5']!, _s5Meta));
    }
    if (data.containsKey('c6')) {
      context.handle(_c6Meta, c6.isAcceptableOrUnknown(data['c6']!, _c6Meta));
    }
    if (data.containsKey('s6')) {
      context.handle(_s6Meta, s6.isAcceptableOrUnknown(data['s6']!, _s6Meta));
    }
    if (data.containsKey('c7')) {
      context.handle(_c7Meta, c7.isAcceptableOrUnknown(data['c7']!, _c7Meta));
    }
    if (data.containsKey('s7')) {
      context.handle(_s7Meta, s7.isAcceptableOrUnknown(data['s7']!, _s7Meta));
    }
    if (data.containsKey('c8')) {
      context.handle(_c8Meta, c8.isAcceptableOrUnknown(data['c8']!, _c8Meta));
    }
    if (data.containsKey('s8')) {
      context.handle(_s8Meta, s8.isAcceptableOrUnknown(data['s8']!, _s8Meta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {teacherId};
  @override
  Teacher map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Teacher(
      teacherId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}teacher_id'],
      )!,
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      ),
      pass: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pass'],
      ),
      n1: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}n1'],
      )!,
      n2: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}n2'],
      ),
      n3: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}n3'],
      ),
      n4: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}n4'],
      )!,
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      c1: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}c1'],
      ),
      s1: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}s1'],
      ),
      c2: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}c2'],
      ),
      s2: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}s2'],
      ),
      c3: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}c3'],
      ),
      s3: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}s3'],
      ),
      c4: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}c4'],
      ),
      s4: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}s4'],
      ),
      c5: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}c5'],
      ),
      s5: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}s5'],
      ),
      c6: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}c6'],
      ),
      s6: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}s6'],
      ),
      c7: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}c7'],
      ),
      s7: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}s7'],
      ),
      c8: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}c8'],
      ),
      s8: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}s8'],
      ),
    );
  }

  @override
  Teachers createAlias(String alias) {
    return Teachers(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'FOREIGN KEY(c1)REFERENCES courses(course)',
    'FOREIGN KEY(c2)REFERENCES courses(course)',
    'FOREIGN KEY(c3)REFERENCES courses(course)',
    'FOREIGN KEY(c4)REFERENCES courses(course)',
    'FOREIGN KEY(c5)REFERENCES courses(course)',
    'FOREIGN KEY(c6)REFERENCES courses(course)',
    'FOREIGN KEY(c7)REFERENCES courses(course)',
    'FOREIGN KEY(c8)REFERENCES courses(course)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class Teacher extends DataClass implements Insertable<Teacher> {
  final int teacherId;

  /// ✅ INTEGER بدل INT
  final String? username;
  final String? pass;
  final String n1;
  final String? n2;
  final String? n3;
  final String n4;
  final String phoneNumber;
  final String? email;

  /// C يرمز للمادة مثلا انجلش 1
  /// S يرمز للشعبة وليس المادة
  ///    يعني ممكن المعلم يدرس انجلش 1 لأكثر من شعبة
  final String? c1;
  final int? s1;
  final String? c2;
  final int? s2;
  final String? c3;
  final int? s3;
  final String? c4;
  final int? s4;
  final String? c5;
  final int? s5;
  final String? c6;
  final int? s6;
  final String? c7;
  final int? s7;
  final String? c8;
  final int? s8;
  const Teacher({
    required this.teacherId,
    this.username,
    this.pass,
    required this.n1,
    this.n2,
    this.n3,
    required this.n4,
    required this.phoneNumber,
    this.email,
    this.c1,
    this.s1,
    this.c2,
    this.s2,
    this.c3,
    this.s3,
    this.c4,
    this.s4,
    this.c5,
    this.s5,
    this.c6,
    this.s6,
    this.c7,
    this.s7,
    this.c8,
    this.s8,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['teacher_id'] = Variable<int>(teacherId);
    if (!nullToAbsent || username != null) {
      map['username'] = Variable<String>(username);
    }
    if (!nullToAbsent || pass != null) {
      map['pass'] = Variable<String>(pass);
    }
    map['n1'] = Variable<String>(n1);
    if (!nullToAbsent || n2 != null) {
      map['n2'] = Variable<String>(n2);
    }
    if (!nullToAbsent || n3 != null) {
      map['n3'] = Variable<String>(n3);
    }
    map['n4'] = Variable<String>(n4);
    map['phone_number'] = Variable<String>(phoneNumber);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    if (!nullToAbsent || c1 != null) {
      map['c1'] = Variable<String>(c1);
    }
    if (!nullToAbsent || s1 != null) {
      map['s1'] = Variable<int>(s1);
    }
    if (!nullToAbsent || c2 != null) {
      map['c2'] = Variable<String>(c2);
    }
    if (!nullToAbsent || s2 != null) {
      map['s2'] = Variable<int>(s2);
    }
    if (!nullToAbsent || c3 != null) {
      map['c3'] = Variable<String>(c3);
    }
    if (!nullToAbsent || s3 != null) {
      map['s3'] = Variable<int>(s3);
    }
    if (!nullToAbsent || c4 != null) {
      map['c4'] = Variable<String>(c4);
    }
    if (!nullToAbsent || s4 != null) {
      map['s4'] = Variable<int>(s4);
    }
    if (!nullToAbsent || c5 != null) {
      map['c5'] = Variable<String>(c5);
    }
    if (!nullToAbsent || s5 != null) {
      map['s5'] = Variable<int>(s5);
    }
    if (!nullToAbsent || c6 != null) {
      map['c6'] = Variable<String>(c6);
    }
    if (!nullToAbsent || s6 != null) {
      map['s6'] = Variable<int>(s6);
    }
    if (!nullToAbsent || c7 != null) {
      map['c7'] = Variable<String>(c7);
    }
    if (!nullToAbsent || s7 != null) {
      map['s7'] = Variable<int>(s7);
    }
    if (!nullToAbsent || c8 != null) {
      map['c8'] = Variable<String>(c8);
    }
    if (!nullToAbsent || s8 != null) {
      map['s8'] = Variable<int>(s8);
    }
    return map;
  }

  TeachersCompanion toCompanion(bool nullToAbsent) {
    return TeachersCompanion(
      teacherId: Value(teacherId),
      username: username == null && nullToAbsent
          ? const Value.absent()
          : Value(username),
      pass: pass == null && nullToAbsent ? const Value.absent() : Value(pass),
      n1: Value(n1),
      n2: n2 == null && nullToAbsent ? const Value.absent() : Value(n2),
      n3: n3 == null && nullToAbsent ? const Value.absent() : Value(n3),
      n4: Value(n4),
      phoneNumber: Value(phoneNumber),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      c1: c1 == null && nullToAbsent ? const Value.absent() : Value(c1),
      s1: s1 == null && nullToAbsent ? const Value.absent() : Value(s1),
      c2: c2 == null && nullToAbsent ? const Value.absent() : Value(c2),
      s2: s2 == null && nullToAbsent ? const Value.absent() : Value(s2),
      c3: c3 == null && nullToAbsent ? const Value.absent() : Value(c3),
      s3: s3 == null && nullToAbsent ? const Value.absent() : Value(s3),
      c4: c4 == null && nullToAbsent ? const Value.absent() : Value(c4),
      s4: s4 == null && nullToAbsent ? const Value.absent() : Value(s4),
      c5: c5 == null && nullToAbsent ? const Value.absent() : Value(c5),
      s5: s5 == null && nullToAbsent ? const Value.absent() : Value(s5),
      c6: c6 == null && nullToAbsent ? const Value.absent() : Value(c6),
      s6: s6 == null && nullToAbsent ? const Value.absent() : Value(s6),
      c7: c7 == null && nullToAbsent ? const Value.absent() : Value(c7),
      s7: s7 == null && nullToAbsent ? const Value.absent() : Value(s7),
      c8: c8 == null && nullToAbsent ? const Value.absent() : Value(c8),
      s8: s8 == null && nullToAbsent ? const Value.absent() : Value(s8),
    );
  }

  factory Teacher.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Teacher(
      teacherId: serializer.fromJson<int>(json['teacher_id']),
      username: serializer.fromJson<String?>(json['username']),
      pass: serializer.fromJson<String?>(json['pass']),
      n1: serializer.fromJson<String>(json['n1']),
      n2: serializer.fromJson<String?>(json['n2']),
      n3: serializer.fromJson<String?>(json['n3']),
      n4: serializer.fromJson<String>(json['n4']),
      phoneNumber: serializer.fromJson<String>(json['phone_number']),
      email: serializer.fromJson<String?>(json['email']),
      c1: serializer.fromJson<String?>(json['c1']),
      s1: serializer.fromJson<int?>(json['s1']),
      c2: serializer.fromJson<String?>(json['c2']),
      s2: serializer.fromJson<int?>(json['s2']),
      c3: serializer.fromJson<String?>(json['c3']),
      s3: serializer.fromJson<int?>(json['s3']),
      c4: serializer.fromJson<String?>(json['c4']),
      s4: serializer.fromJson<int?>(json['s4']),
      c5: serializer.fromJson<String?>(json['c5']),
      s5: serializer.fromJson<int?>(json['s5']),
      c6: serializer.fromJson<String?>(json['c6']),
      s6: serializer.fromJson<int?>(json['s6']),
      c7: serializer.fromJson<String?>(json['c7']),
      s7: serializer.fromJson<int?>(json['s7']),
      c8: serializer.fromJson<String?>(json['c8']),
      s8: serializer.fromJson<int?>(json['s8']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'teacher_id': serializer.toJson<int>(teacherId),
      'username': serializer.toJson<String?>(username),
      'pass': serializer.toJson<String?>(pass),
      'n1': serializer.toJson<String>(n1),
      'n2': serializer.toJson<String?>(n2),
      'n3': serializer.toJson<String?>(n3),
      'n4': serializer.toJson<String>(n4),
      'phone_number': serializer.toJson<String>(phoneNumber),
      'email': serializer.toJson<String?>(email),
      'c1': serializer.toJson<String?>(c1),
      's1': serializer.toJson<int?>(s1),
      'c2': serializer.toJson<String?>(c2),
      's2': serializer.toJson<int?>(s2),
      'c3': serializer.toJson<String?>(c3),
      's3': serializer.toJson<int?>(s3),
      'c4': serializer.toJson<String?>(c4),
      's4': serializer.toJson<int?>(s4),
      'c5': serializer.toJson<String?>(c5),
      's5': serializer.toJson<int?>(s5),
      'c6': serializer.toJson<String?>(c6),
      's6': serializer.toJson<int?>(s6),
      'c7': serializer.toJson<String?>(c7),
      's7': serializer.toJson<int?>(s7),
      'c8': serializer.toJson<String?>(c8),
      's8': serializer.toJson<int?>(s8),
    };
  }

  Teacher copyWith({
    int? teacherId,
    Value<String?> username = const Value.absent(),
    Value<String?> pass = const Value.absent(),
    String? n1,
    Value<String?> n2 = const Value.absent(),
    Value<String?> n3 = const Value.absent(),
    String? n4,
    String? phoneNumber,
    Value<String?> email = const Value.absent(),
    Value<String?> c1 = const Value.absent(),
    Value<int?> s1 = const Value.absent(),
    Value<String?> c2 = const Value.absent(),
    Value<int?> s2 = const Value.absent(),
    Value<String?> c3 = const Value.absent(),
    Value<int?> s3 = const Value.absent(),
    Value<String?> c4 = const Value.absent(),
    Value<int?> s4 = const Value.absent(),
    Value<String?> c5 = const Value.absent(),
    Value<int?> s5 = const Value.absent(),
    Value<String?> c6 = const Value.absent(),
    Value<int?> s6 = const Value.absent(),
    Value<String?> c7 = const Value.absent(),
    Value<int?> s7 = const Value.absent(),
    Value<String?> c8 = const Value.absent(),
    Value<int?> s8 = const Value.absent(),
  }) => Teacher(
    teacherId: teacherId ?? this.teacherId,
    username: username.present ? username.value : this.username,
    pass: pass.present ? pass.value : this.pass,
    n1: n1 ?? this.n1,
    n2: n2.present ? n2.value : this.n2,
    n3: n3.present ? n3.value : this.n3,
    n4: n4 ?? this.n4,
    phoneNumber: phoneNumber ?? this.phoneNumber,
    email: email.present ? email.value : this.email,
    c1: c1.present ? c1.value : this.c1,
    s1: s1.present ? s1.value : this.s1,
    c2: c2.present ? c2.value : this.c2,
    s2: s2.present ? s2.value : this.s2,
    c3: c3.present ? c3.value : this.c3,
    s3: s3.present ? s3.value : this.s3,
    c4: c4.present ? c4.value : this.c4,
    s4: s4.present ? s4.value : this.s4,
    c5: c5.present ? c5.value : this.c5,
    s5: s5.present ? s5.value : this.s5,
    c6: c6.present ? c6.value : this.c6,
    s6: s6.present ? s6.value : this.s6,
    c7: c7.present ? c7.value : this.c7,
    s7: s7.present ? s7.value : this.s7,
    c8: c8.present ? c8.value : this.c8,
    s8: s8.present ? s8.value : this.s8,
  );
  Teacher copyWithCompanion(TeachersCompanion data) {
    return Teacher(
      teacherId: data.teacherId.present ? data.teacherId.value : this.teacherId,
      username: data.username.present ? data.username.value : this.username,
      pass: data.pass.present ? data.pass.value : this.pass,
      n1: data.n1.present ? data.n1.value : this.n1,
      n2: data.n2.present ? data.n2.value : this.n2,
      n3: data.n3.present ? data.n3.value : this.n3,
      n4: data.n4.present ? data.n4.value : this.n4,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      email: data.email.present ? data.email.value : this.email,
      c1: data.c1.present ? data.c1.value : this.c1,
      s1: data.s1.present ? data.s1.value : this.s1,
      c2: data.c2.present ? data.c2.value : this.c2,
      s2: data.s2.present ? data.s2.value : this.s2,
      c3: data.c3.present ? data.c3.value : this.c3,
      s3: data.s3.present ? data.s3.value : this.s3,
      c4: data.c4.present ? data.c4.value : this.c4,
      s4: data.s4.present ? data.s4.value : this.s4,
      c5: data.c5.present ? data.c5.value : this.c5,
      s5: data.s5.present ? data.s5.value : this.s5,
      c6: data.c6.present ? data.c6.value : this.c6,
      s6: data.s6.present ? data.s6.value : this.s6,
      c7: data.c7.present ? data.c7.value : this.c7,
      s7: data.s7.present ? data.s7.value : this.s7,
      c8: data.c8.present ? data.c8.value : this.c8,
      s8: data.s8.present ? data.s8.value : this.s8,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Teacher(')
          ..write('teacherId: $teacherId, ')
          ..write('username: $username, ')
          ..write('pass: $pass, ')
          ..write('n1: $n1, ')
          ..write('n2: $n2, ')
          ..write('n3: $n3, ')
          ..write('n4: $n4, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('c1: $c1, ')
          ..write('s1: $s1, ')
          ..write('c2: $c2, ')
          ..write('s2: $s2, ')
          ..write('c3: $c3, ')
          ..write('s3: $s3, ')
          ..write('c4: $c4, ')
          ..write('s4: $s4, ')
          ..write('c5: $c5, ')
          ..write('s5: $s5, ')
          ..write('c6: $c6, ')
          ..write('s6: $s6, ')
          ..write('c7: $c7, ')
          ..write('s7: $s7, ')
          ..write('c8: $c8, ')
          ..write('s8: $s8')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    teacherId,
    username,
    pass,
    n1,
    n2,
    n3,
    n4,
    phoneNumber,
    email,
    c1,
    s1,
    c2,
    s2,
    c3,
    s3,
    c4,
    s4,
    c5,
    s5,
    c6,
    s6,
    c7,
    s7,
    c8,
    s8,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Teacher &&
          other.teacherId == this.teacherId &&
          other.username == this.username &&
          other.pass == this.pass &&
          other.n1 == this.n1 &&
          other.n2 == this.n2 &&
          other.n3 == this.n3 &&
          other.n4 == this.n4 &&
          other.phoneNumber == this.phoneNumber &&
          other.email == this.email &&
          other.c1 == this.c1 &&
          other.s1 == this.s1 &&
          other.c2 == this.c2 &&
          other.s2 == this.s2 &&
          other.c3 == this.c3 &&
          other.s3 == this.s3 &&
          other.c4 == this.c4 &&
          other.s4 == this.s4 &&
          other.c5 == this.c5 &&
          other.s5 == this.s5 &&
          other.c6 == this.c6 &&
          other.s6 == this.s6 &&
          other.c7 == this.c7 &&
          other.s7 == this.s7 &&
          other.c8 == this.c8 &&
          other.s8 == this.s8);
}

class TeachersCompanion extends UpdateCompanion<Teacher> {
  final Value<int> teacherId;
  final Value<String?> username;
  final Value<String?> pass;
  final Value<String> n1;
  final Value<String?> n2;
  final Value<String?> n3;
  final Value<String> n4;
  final Value<String> phoneNumber;
  final Value<String?> email;
  final Value<String?> c1;
  final Value<int?> s1;
  final Value<String?> c2;
  final Value<int?> s2;
  final Value<String?> c3;
  final Value<int?> s3;
  final Value<String?> c4;
  final Value<int?> s4;
  final Value<String?> c5;
  final Value<int?> s5;
  final Value<String?> c6;
  final Value<int?> s6;
  final Value<String?> c7;
  final Value<int?> s7;
  final Value<String?> c8;
  final Value<int?> s8;
  const TeachersCompanion({
    this.teacherId = const Value.absent(),
    this.username = const Value.absent(),
    this.pass = const Value.absent(),
    this.n1 = const Value.absent(),
    this.n2 = const Value.absent(),
    this.n3 = const Value.absent(),
    this.n4 = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.email = const Value.absent(),
    this.c1 = const Value.absent(),
    this.s1 = const Value.absent(),
    this.c2 = const Value.absent(),
    this.s2 = const Value.absent(),
    this.c3 = const Value.absent(),
    this.s3 = const Value.absent(),
    this.c4 = const Value.absent(),
    this.s4 = const Value.absent(),
    this.c5 = const Value.absent(),
    this.s5 = const Value.absent(),
    this.c6 = const Value.absent(),
    this.s6 = const Value.absent(),
    this.c7 = const Value.absent(),
    this.s7 = const Value.absent(),
    this.c8 = const Value.absent(),
    this.s8 = const Value.absent(),
  });
  TeachersCompanion.insert({
    this.teacherId = const Value.absent(),
    this.username = const Value.absent(),
    this.pass = const Value.absent(),
    required String n1,
    this.n2 = const Value.absent(),
    this.n3 = const Value.absent(),
    required String n4,
    required String phoneNumber,
    this.email = const Value.absent(),
    this.c1 = const Value.absent(),
    this.s1 = const Value.absent(),
    this.c2 = const Value.absent(),
    this.s2 = const Value.absent(),
    this.c3 = const Value.absent(),
    this.s3 = const Value.absent(),
    this.c4 = const Value.absent(),
    this.s4 = const Value.absent(),
    this.c5 = const Value.absent(),
    this.s5 = const Value.absent(),
    this.c6 = const Value.absent(),
    this.s6 = const Value.absent(),
    this.c7 = const Value.absent(),
    this.s7 = const Value.absent(),
    this.c8 = const Value.absent(),
    this.s8 = const Value.absent(),
  }) : n1 = Value(n1),
       n4 = Value(n4),
       phoneNumber = Value(phoneNumber);
  static Insertable<Teacher> custom({
    Expression<int>? teacherId,
    Expression<String>? username,
    Expression<String>? pass,
    Expression<String>? n1,
    Expression<String>? n2,
    Expression<String>? n3,
    Expression<String>? n4,
    Expression<String>? phoneNumber,
    Expression<String>? email,
    Expression<String>? c1,
    Expression<int>? s1,
    Expression<String>? c2,
    Expression<int>? s2,
    Expression<String>? c3,
    Expression<int>? s3,
    Expression<String>? c4,
    Expression<int>? s4,
    Expression<String>? c5,
    Expression<int>? s5,
    Expression<String>? c6,
    Expression<int>? s6,
    Expression<String>? c7,
    Expression<int>? s7,
    Expression<String>? c8,
    Expression<int>? s8,
  }) {
    return RawValuesInsertable({
      if (teacherId != null) 'teacher_id': teacherId,
      if (username != null) 'username': username,
      if (pass != null) 'pass': pass,
      if (n1 != null) 'n1': n1,
      if (n2 != null) 'n2': n2,
      if (n3 != null) 'n3': n3,
      if (n4 != null) 'n4': n4,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (email != null) 'email': email,
      if (c1 != null) 'c1': c1,
      if (s1 != null) 's1': s1,
      if (c2 != null) 'c2': c2,
      if (s2 != null) 's2': s2,
      if (c3 != null) 'c3': c3,
      if (s3 != null) 's3': s3,
      if (c4 != null) 'c4': c4,
      if (s4 != null) 's4': s4,
      if (c5 != null) 'c5': c5,
      if (s5 != null) 's5': s5,
      if (c6 != null) 'c6': c6,
      if (s6 != null) 's6': s6,
      if (c7 != null) 'c7': c7,
      if (s7 != null) 's7': s7,
      if (c8 != null) 'c8': c8,
      if (s8 != null) 's8': s8,
    });
  }

  TeachersCompanion copyWith({
    Value<int>? teacherId,
    Value<String?>? username,
    Value<String?>? pass,
    Value<String>? n1,
    Value<String?>? n2,
    Value<String?>? n3,
    Value<String>? n4,
    Value<String>? phoneNumber,
    Value<String?>? email,
    Value<String?>? c1,
    Value<int?>? s1,
    Value<String?>? c2,
    Value<int?>? s2,
    Value<String?>? c3,
    Value<int?>? s3,
    Value<String?>? c4,
    Value<int?>? s4,
    Value<String?>? c5,
    Value<int?>? s5,
    Value<String?>? c6,
    Value<int?>? s6,
    Value<String?>? c7,
    Value<int?>? s7,
    Value<String?>? c8,
    Value<int?>? s8,
  }) {
    return TeachersCompanion(
      teacherId: teacherId ?? this.teacherId,
      username: username ?? this.username,
      pass: pass ?? this.pass,
      n1: n1 ?? this.n1,
      n2: n2 ?? this.n2,
      n3: n3 ?? this.n3,
      n4: n4 ?? this.n4,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      c1: c1 ?? this.c1,
      s1: s1 ?? this.s1,
      c2: c2 ?? this.c2,
      s2: s2 ?? this.s2,
      c3: c3 ?? this.c3,
      s3: s3 ?? this.s3,
      c4: c4 ?? this.c4,
      s4: s4 ?? this.s4,
      c5: c5 ?? this.c5,
      s5: s5 ?? this.s5,
      c6: c6 ?? this.c6,
      s6: s6 ?? this.s6,
      c7: c7 ?? this.c7,
      s7: s7 ?? this.s7,
      c8: c8 ?? this.c8,
      s8: s8 ?? this.s8,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (teacherId.present) {
      map['teacher_id'] = Variable<int>(teacherId.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (pass.present) {
      map['pass'] = Variable<String>(pass.value);
    }
    if (n1.present) {
      map['n1'] = Variable<String>(n1.value);
    }
    if (n2.present) {
      map['n2'] = Variable<String>(n2.value);
    }
    if (n3.present) {
      map['n3'] = Variable<String>(n3.value);
    }
    if (n4.present) {
      map['n4'] = Variable<String>(n4.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (c1.present) {
      map['c1'] = Variable<String>(c1.value);
    }
    if (s1.present) {
      map['s1'] = Variable<int>(s1.value);
    }
    if (c2.present) {
      map['c2'] = Variable<String>(c2.value);
    }
    if (s2.present) {
      map['s2'] = Variable<int>(s2.value);
    }
    if (c3.present) {
      map['c3'] = Variable<String>(c3.value);
    }
    if (s3.present) {
      map['s3'] = Variable<int>(s3.value);
    }
    if (c4.present) {
      map['c4'] = Variable<String>(c4.value);
    }
    if (s4.present) {
      map['s4'] = Variable<int>(s4.value);
    }
    if (c5.present) {
      map['c5'] = Variable<String>(c5.value);
    }
    if (s5.present) {
      map['s5'] = Variable<int>(s5.value);
    }
    if (c6.present) {
      map['c6'] = Variable<String>(c6.value);
    }
    if (s6.present) {
      map['s6'] = Variable<int>(s6.value);
    }
    if (c7.present) {
      map['c7'] = Variable<String>(c7.value);
    }
    if (s7.present) {
      map['s7'] = Variable<int>(s7.value);
    }
    if (c8.present) {
      map['c8'] = Variable<String>(c8.value);
    }
    if (s8.present) {
      map['s8'] = Variable<int>(s8.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TeachersCompanion(')
          ..write('teacherId: $teacherId, ')
          ..write('username: $username, ')
          ..write('pass: $pass, ')
          ..write('n1: $n1, ')
          ..write('n2: $n2, ')
          ..write('n3: $n3, ')
          ..write('n4: $n4, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('c1: $c1, ')
          ..write('s1: $s1, ')
          ..write('c2: $c2, ')
          ..write('s2: $s2, ')
          ..write('c3: $c3, ')
          ..write('s3: $s3, ')
          ..write('c4: $c4, ')
          ..write('s4: $s4, ')
          ..write('c5: $c5, ')
          ..write('s5: $s5, ')
          ..write('c6: $c6, ')
          ..write('s6: $s6, ')
          ..write('c7: $c7, ')
          ..write('s7: $s7, ')
          ..write('c8: $c8, ')
          ..write('s8: $s8')
          ..write(')'))
        .toString();
  }
}

class Classes extends Table with TableInfo<Classes, ClassesData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Classes(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _courseMeta = const VerificationMeta('course');
  late final GeneratedColumn<String> course = GeneratedColumn<String>(
    'course',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _sectionMeta = const VerificationMeta(
    'section',
  );
  late final GeneratedColumn<int> section = GeneratedColumn<int>(
    'section',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _teacherIdMeta = const VerificationMeta(
    'teacherId',
  );
  late final GeneratedColumn<int> teacherId = GeneratedColumn<int>(
    'teacher_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _roomClassMeta = const VerificationMeta(
    'roomClass',
  );
  late final GeneratedColumn<String> roomClass = GeneratedColumn<String>(
    'room_class',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _startCourseMeta = const VerificationMeta(
    'startCourse',
  );
  late final GeneratedColumn<DateTime> startCourse = GeneratedColumn<DateTime>(
    'start_course',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _revenueMeta = const VerificationMeta(
    'revenue',
  );
  late final GeneratedColumn<double> revenue = GeneratedColumn<double>(
    'revenue',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _countStudentMeta = const VerificationMeta(
    'countStudent',
  );
  late final GeneratedColumn<int> countStudent = GeneratedColumn<int>(
    'count_student',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    course,
    section,
    teacherId,
    roomClass,
    startCourse,
    revenue,
    countStudent,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'classes';
  @override
  VerificationContext validateIntegrity(
    Insertable<ClassesData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('course')) {
      context.handle(
        _courseMeta,
        course.isAcceptableOrUnknown(data['course']!, _courseMeta),
      );
    } else if (isInserting) {
      context.missing(_courseMeta);
    }
    if (data.containsKey('section')) {
      context.handle(
        _sectionMeta,
        section.isAcceptableOrUnknown(data['section']!, _sectionMeta),
      );
    } else if (isInserting) {
      context.missing(_sectionMeta);
    }
    if (data.containsKey('teacher_id')) {
      context.handle(
        _teacherIdMeta,
        teacherId.isAcceptableOrUnknown(data['teacher_id']!, _teacherIdMeta),
      );
    } else if (isInserting) {
      context.missing(_teacherIdMeta);
    }
    if (data.containsKey('room_class')) {
      context.handle(
        _roomClassMeta,
        roomClass.isAcceptableOrUnknown(data['room_class']!, _roomClassMeta),
      );
    }
    if (data.containsKey('start_course')) {
      context.handle(
        _startCourseMeta,
        startCourse.isAcceptableOrUnknown(
          data['start_course']!,
          _startCourseMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startCourseMeta);
    }
    if (data.containsKey('revenue')) {
      context.handle(
        _revenueMeta,
        revenue.isAcceptableOrUnknown(data['revenue']!, _revenueMeta),
      );
    }
    if (data.containsKey('count_student')) {
      context.handle(
        _countStudentMeta,
        countStudent.isAcceptableOrUnknown(
          data['count_student']!,
          _countStudentMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  ClassesData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ClassesData(
      course: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course'],
      )!,
      section: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}section'],
      )!,
      teacherId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}teacher_id'],
      )!,
      roomClass: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}room_class'],
      ),
      startCourse: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}start_course'],
      )!,
      revenue: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}revenue'],
      ),
      countStudent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}count_student'],
      ),
    );
  }

  @override
  Classes createAlias(String alias) {
    return Classes(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'FOREIGN KEY(course)REFERENCES courses(course)',
    'FOREIGN KEY(teacher_id)REFERENCES teachers(teacher_id)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class ClassesData extends DataClass implements Insertable<ClassesData> {
  final String course;

  /// المادة\مقرر وهي ال c
  final int section;

  /// الشعبة وهي ال s
  final int teacherId;

  /// المعلم الذي يدرس المادة
  final String? roomClass;

  /// رقم القاعة
  final DateTime startCourse;

  /// تاريخ بداية الكورس
  final double? revenue;

  /// الايرادات من هذه الشعبة
  final int? countStudent;
  const ClassesData({
    required this.course,
    required this.section,
    required this.teacherId,
    this.roomClass,
    required this.startCourse,
    this.revenue,
    this.countStudent,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['course'] = Variable<String>(course);
    map['section'] = Variable<int>(section);
    map['teacher_id'] = Variable<int>(teacherId);
    if (!nullToAbsent || roomClass != null) {
      map['room_class'] = Variable<String>(roomClass);
    }
    map['start_course'] = Variable<DateTime>(startCourse);
    if (!nullToAbsent || revenue != null) {
      map['revenue'] = Variable<double>(revenue);
    }
    if (!nullToAbsent || countStudent != null) {
      map['count_student'] = Variable<int>(countStudent);
    }
    return map;
  }

  ClassesCompanion toCompanion(bool nullToAbsent) {
    return ClassesCompanion(
      course: Value(course),
      section: Value(section),
      teacherId: Value(teacherId),
      roomClass: roomClass == null && nullToAbsent
          ? const Value.absent()
          : Value(roomClass),
      startCourse: Value(startCourse),
      revenue: revenue == null && nullToAbsent
          ? const Value.absent()
          : Value(revenue),
      countStudent: countStudent == null && nullToAbsent
          ? const Value.absent()
          : Value(countStudent),
    );
  }

  factory ClassesData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ClassesData(
      course: serializer.fromJson<String>(json['course']),
      section: serializer.fromJson<int>(json['section']),
      teacherId: serializer.fromJson<int>(json['teacher_id']),
      roomClass: serializer.fromJson<String?>(json['room_class']),
      startCourse: serializer.fromJson<DateTime>(json['start_course']),
      revenue: serializer.fromJson<double?>(json['revenue']),
      countStudent: serializer.fromJson<int?>(json['count_student']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'course': serializer.toJson<String>(course),
      'section': serializer.toJson<int>(section),
      'teacher_id': serializer.toJson<int>(teacherId),
      'room_class': serializer.toJson<String?>(roomClass),
      'start_course': serializer.toJson<DateTime>(startCourse),
      'revenue': serializer.toJson<double?>(revenue),
      'count_student': serializer.toJson<int?>(countStudent),
    };
  }

  ClassesData copyWith({
    String? course,
    int? section,
    int? teacherId,
    Value<String?> roomClass = const Value.absent(),
    DateTime? startCourse,
    Value<double?> revenue = const Value.absent(),
    Value<int?> countStudent = const Value.absent(),
  }) => ClassesData(
    course: course ?? this.course,
    section: section ?? this.section,
    teacherId: teacherId ?? this.teacherId,
    roomClass: roomClass.present ? roomClass.value : this.roomClass,
    startCourse: startCourse ?? this.startCourse,
    revenue: revenue.present ? revenue.value : this.revenue,
    countStudent: countStudent.present ? countStudent.value : this.countStudent,
  );
  ClassesData copyWithCompanion(ClassesCompanion data) {
    return ClassesData(
      course: data.course.present ? data.course.value : this.course,
      section: data.section.present ? data.section.value : this.section,
      teacherId: data.teacherId.present ? data.teacherId.value : this.teacherId,
      roomClass: data.roomClass.present ? data.roomClass.value : this.roomClass,
      startCourse: data.startCourse.present
          ? data.startCourse.value
          : this.startCourse,
      revenue: data.revenue.present ? data.revenue.value : this.revenue,
      countStudent: data.countStudent.present
          ? data.countStudent.value
          : this.countStudent,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ClassesData(')
          ..write('course: $course, ')
          ..write('section: $section, ')
          ..write('teacherId: $teacherId, ')
          ..write('roomClass: $roomClass, ')
          ..write('startCourse: $startCourse, ')
          ..write('revenue: $revenue, ')
          ..write('countStudent: $countStudent')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    course,
    section,
    teacherId,
    roomClass,
    startCourse,
    revenue,
    countStudent,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ClassesData &&
          other.course == this.course &&
          other.section == this.section &&
          other.teacherId == this.teacherId &&
          other.roomClass == this.roomClass &&
          other.startCourse == this.startCourse &&
          other.revenue == this.revenue &&
          other.countStudent == this.countStudent);
}

class ClassesCompanion extends UpdateCompanion<ClassesData> {
  final Value<String> course;
  final Value<int> section;
  final Value<int> teacherId;
  final Value<String?> roomClass;
  final Value<DateTime> startCourse;
  final Value<double?> revenue;
  final Value<int?> countStudent;
  final Value<int> rowid;
  const ClassesCompanion({
    this.course = const Value.absent(),
    this.section = const Value.absent(),
    this.teacherId = const Value.absent(),
    this.roomClass = const Value.absent(),
    this.startCourse = const Value.absent(),
    this.revenue = const Value.absent(),
    this.countStudent = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ClassesCompanion.insert({
    required String course,
    required int section,
    required int teacherId,
    this.roomClass = const Value.absent(),
    required DateTime startCourse,
    this.revenue = const Value.absent(),
    this.countStudent = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : course = Value(course),
       section = Value(section),
       teacherId = Value(teacherId),
       startCourse = Value(startCourse);
  static Insertable<ClassesData> custom({
    Expression<String>? course,
    Expression<int>? section,
    Expression<int>? teacherId,
    Expression<String>? roomClass,
    Expression<DateTime>? startCourse,
    Expression<double>? revenue,
    Expression<int>? countStudent,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (course != null) 'course': course,
      if (section != null) 'section': section,
      if (teacherId != null) 'teacher_id': teacherId,
      if (roomClass != null) 'room_class': roomClass,
      if (startCourse != null) 'start_course': startCourse,
      if (revenue != null) 'revenue': revenue,
      if (countStudent != null) 'count_student': countStudent,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ClassesCompanion copyWith({
    Value<String>? course,
    Value<int>? section,
    Value<int>? teacherId,
    Value<String?>? roomClass,
    Value<DateTime>? startCourse,
    Value<double?>? revenue,
    Value<int?>? countStudent,
    Value<int>? rowid,
  }) {
    return ClassesCompanion(
      course: course ?? this.course,
      section: section ?? this.section,
      teacherId: teacherId ?? this.teacherId,
      roomClass: roomClass ?? this.roomClass,
      startCourse: startCourse ?? this.startCourse,
      revenue: revenue ?? this.revenue,
      countStudent: countStudent ?? this.countStudent,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (course.present) {
      map['course'] = Variable<String>(course.value);
    }
    if (section.present) {
      map['section'] = Variable<int>(section.value);
    }
    if (teacherId.present) {
      map['teacher_id'] = Variable<int>(teacherId.value);
    }
    if (roomClass.present) {
      map['room_class'] = Variable<String>(roomClass.value);
    }
    if (startCourse.present) {
      map['start_course'] = Variable<DateTime>(startCourse.value);
    }
    if (revenue.present) {
      map['revenue'] = Variable<double>(revenue.value);
    }
    if (countStudent.present) {
      map['count_student'] = Variable<int>(countStudent.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ClassesCompanion(')
          ..write('course: $course, ')
          ..write('section: $section, ')
          ..write('teacherId: $teacherId, ')
          ..write('roomClass: $roomClass, ')
          ..write('startCourse: $startCourse, ')
          ..write('revenue: $revenue, ')
          ..write('countStudent: $countStudent, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Student extends Table with TableInfo<Student, StudentData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Student(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY',
  );
  static const VerificationMeta _usernameMeta = const VerificationMeta(
    'username',
  );
  late final GeneratedColumn<String> username = GeneratedColumn<String>(
    'username',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _passMeta = const VerificationMeta('pass');
  late final GeneratedColumn<String> pass = GeneratedColumn<String>(
    'pass',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _n1Meta = const VerificationMeta('n1');
  late final GeneratedColumn<String> n1 = GeneratedColumn<String>(
    'n1',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _n2Meta = const VerificationMeta('n2');
  late final GeneratedColumn<String> n2 = GeneratedColumn<String>(
    'n2',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _n3Meta = const VerificationMeta('n3');
  late final GeneratedColumn<String> n3 = GeneratedColumn<String>(
    'n3',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _n4Meta = const VerificationMeta('n4');
  late final GeneratedColumn<String> n4 = GeneratedColumn<String>(
    'n4',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _birthDateMeta = const VerificationMeta(
    'birthDate',
  );
  late final GeneratedColumn<DateTime> birthDate = GeneratedColumn<DateTime>(
    'birth_date',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _genderMeta = const VerificationMeta('gender');
  late final GeneratedColumn<String> gender = GeneratedColumn<String>(
    'gender',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (gender IN (\'M\', \'F\'))',
  );
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _courseMeta = const VerificationMeta('course');
  late final GeneratedColumn<String> course = GeneratedColumn<String>(
    'course',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _paymentStatusMeta = const VerificationMeta(
    'paymentStatus',
  );
  late final GeneratedColumn<String> paymentStatus = GeneratedColumn<String>(
    'payment_status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _costMeta = const VerificationMeta('cost');
  late final GeneratedColumn<double> cost = GeneratedColumn<double>(
    'cost',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _teacherIdMeta = const VerificationMeta(
    'teacherId',
  );
  late final GeneratedColumn<int> teacherId = GeneratedColumn<int>(
    'teacher_id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    username,
    pass,
    n1,
    n2,
    n3,
    n4,
    birthDate,
    gender,
    phoneNumber,
    email,
    course,
    paymentStatus,
    cost,
    teacherId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'student';
  @override
  VerificationContext validateIntegrity(
    Insertable<StudentData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('username')) {
      context.handle(
        _usernameMeta,
        username.isAcceptableOrUnknown(data['username']!, _usernameMeta),
      );
    }
    if (data.containsKey('pass')) {
      context.handle(
        _passMeta,
        pass.isAcceptableOrUnknown(data['pass']!, _passMeta),
      );
    }
    if (data.containsKey('n1')) {
      context.handle(_n1Meta, n1.isAcceptableOrUnknown(data['n1']!, _n1Meta));
    } else if (isInserting) {
      context.missing(_n1Meta);
    }
    if (data.containsKey('n2')) {
      context.handle(_n2Meta, n2.isAcceptableOrUnknown(data['n2']!, _n2Meta));
    } else if (isInserting) {
      context.missing(_n2Meta);
    }
    if (data.containsKey('n3')) {
      context.handle(_n3Meta, n3.isAcceptableOrUnknown(data['n3']!, _n3Meta));
    }
    if (data.containsKey('n4')) {
      context.handle(_n4Meta, n4.isAcceptableOrUnknown(data['n4']!, _n4Meta));
    }
    if (data.containsKey('birth_date')) {
      context.handle(
        _birthDateMeta,
        birthDate.isAcceptableOrUnknown(data['birth_date']!, _birthDateMeta),
      );
    }
    if (data.containsKey('gender')) {
      context.handle(
        _genderMeta,
        gender.isAcceptableOrUnknown(data['gender']!, _genderMeta),
      );
    } else if (isInserting) {
      context.missing(_genderMeta);
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_phoneNumberMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    }
    if (data.containsKey('course')) {
      context.handle(
        _courseMeta,
        course.isAcceptableOrUnknown(data['course']!, _courseMeta),
      );
    } else if (isInserting) {
      context.missing(_courseMeta);
    }
    if (data.containsKey('payment_status')) {
      context.handle(
        _paymentStatusMeta,
        paymentStatus.isAcceptableOrUnknown(
          data['payment_status']!,
          _paymentStatusMeta,
        ),
      );
    }
    if (data.containsKey('cost')) {
      context.handle(
        _costMeta,
        cost.isAcceptableOrUnknown(data['cost']!, _costMeta),
      );
    }
    if (data.containsKey('teacher_id')) {
      context.handle(
        _teacherIdMeta,
        teacherId.isAcceptableOrUnknown(data['teacher_id']!, _teacherIdMeta),
      );
    } else if (isInserting) {
      context.missing(_teacherIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  StudentData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StudentData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      username: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}username'],
      ),
      pass: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pass'],
      ),
      n1: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}n1'],
      )!,
      n2: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}n2'],
      )!,
      n3: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}n3'],
      ),
      n4: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}n4'],
      ),
      birthDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}birth_date'],
      ),
      gender: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}gender'],
      )!,
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      ),
      course: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course'],
      )!,
      paymentStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payment_status'],
      ),
      cost: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cost'],
      ),
      teacherId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}teacher_id'],
      )!,
    );
  }

  @override
  Student createAlias(String alias) {
    return Student(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'FOREIGN KEY(course)REFERENCES courses(course)',
    'FOREIGN KEY(teacher_id)REFERENCES teachers(teacher_id)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class StudentData extends DataClass implements Insertable<StudentData> {
  final String? id;
  final String? username;
  final String? pass;
  final String n1;
  final String n2;
  final String? n3;
  final String? n4;
  final DateTime? birthDate;
  final String gender;
  final String phoneNumber;
  final String? email;
  final String course;

  /// Course ID
  final String? paymentStatus;
  final double? cost;
  final int teacherId;
  const StudentData({
    this.id,
    this.username,
    this.pass,
    required this.n1,
    required this.n2,
    this.n3,
    this.n4,
    this.birthDate,
    required this.gender,
    required this.phoneNumber,
    this.email,
    required this.course,
    this.paymentStatus,
    this.cost,
    required this.teacherId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    if (!nullToAbsent || username != null) {
      map['username'] = Variable<String>(username);
    }
    if (!nullToAbsent || pass != null) {
      map['pass'] = Variable<String>(pass);
    }
    map['n1'] = Variable<String>(n1);
    map['n2'] = Variable<String>(n2);
    if (!nullToAbsent || n3 != null) {
      map['n3'] = Variable<String>(n3);
    }
    if (!nullToAbsent || n4 != null) {
      map['n4'] = Variable<String>(n4);
    }
    if (!nullToAbsent || birthDate != null) {
      map['birth_date'] = Variable<DateTime>(birthDate);
    }
    map['gender'] = Variable<String>(gender);
    map['phone_number'] = Variable<String>(phoneNumber);
    if (!nullToAbsent || email != null) {
      map['email'] = Variable<String>(email);
    }
    map['course'] = Variable<String>(course);
    if (!nullToAbsent || paymentStatus != null) {
      map['payment_status'] = Variable<String>(paymentStatus);
    }
    if (!nullToAbsent || cost != null) {
      map['cost'] = Variable<double>(cost);
    }
    map['teacher_id'] = Variable<int>(teacherId);
    return map;
  }

  StudentCompanion toCompanion(bool nullToAbsent) {
    return StudentCompanion(
      id: id == null && nullToAbsent ? const Value.absent() : Value(id),
      username: username == null && nullToAbsent
          ? const Value.absent()
          : Value(username),
      pass: pass == null && nullToAbsent ? const Value.absent() : Value(pass),
      n1: Value(n1),
      n2: Value(n2),
      n3: n3 == null && nullToAbsent ? const Value.absent() : Value(n3),
      n4: n4 == null && nullToAbsent ? const Value.absent() : Value(n4),
      birthDate: birthDate == null && nullToAbsent
          ? const Value.absent()
          : Value(birthDate),
      gender: Value(gender),
      phoneNumber: Value(phoneNumber),
      email: email == null && nullToAbsent
          ? const Value.absent()
          : Value(email),
      course: Value(course),
      paymentStatus: paymentStatus == null && nullToAbsent
          ? const Value.absent()
          : Value(paymentStatus),
      cost: cost == null && nullToAbsent ? const Value.absent() : Value(cost),
      teacherId: Value(teacherId),
    );
  }

  factory StudentData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StudentData(
      id: serializer.fromJson<String?>(json['id']),
      username: serializer.fromJson<String?>(json['username']),
      pass: serializer.fromJson<String?>(json['pass']),
      n1: serializer.fromJson<String>(json['n1']),
      n2: serializer.fromJson<String>(json['n2']),
      n3: serializer.fromJson<String?>(json['n3']),
      n4: serializer.fromJson<String?>(json['n4']),
      birthDate: serializer.fromJson<DateTime?>(json['birth_date']),
      gender: serializer.fromJson<String>(json['gender']),
      phoneNumber: serializer.fromJson<String>(json['phone_number']),
      email: serializer.fromJson<String?>(json['email']),
      course: serializer.fromJson<String>(json['course']),
      paymentStatus: serializer.fromJson<String?>(json['payment_status']),
      cost: serializer.fromJson<double?>(json['cost']),
      teacherId: serializer.fromJson<int>(json['teacher_id']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'username': serializer.toJson<String?>(username),
      'pass': serializer.toJson<String?>(pass),
      'n1': serializer.toJson<String>(n1),
      'n2': serializer.toJson<String>(n2),
      'n3': serializer.toJson<String?>(n3),
      'n4': serializer.toJson<String?>(n4),
      'birth_date': serializer.toJson<DateTime?>(birthDate),
      'gender': serializer.toJson<String>(gender),
      'phone_number': serializer.toJson<String>(phoneNumber),
      'email': serializer.toJson<String?>(email),
      'course': serializer.toJson<String>(course),
      'payment_status': serializer.toJson<String?>(paymentStatus),
      'cost': serializer.toJson<double?>(cost),
      'teacher_id': serializer.toJson<int>(teacherId),
    };
  }

  StudentData copyWith({
    Value<String?> id = const Value.absent(),
    Value<String?> username = const Value.absent(),
    Value<String?> pass = const Value.absent(),
    String? n1,
    String? n2,
    Value<String?> n3 = const Value.absent(),
    Value<String?> n4 = const Value.absent(),
    Value<DateTime?> birthDate = const Value.absent(),
    String? gender,
    String? phoneNumber,
    Value<String?> email = const Value.absent(),
    String? course,
    Value<String?> paymentStatus = const Value.absent(),
    Value<double?> cost = const Value.absent(),
    int? teacherId,
  }) => StudentData(
    id: id.present ? id.value : this.id,
    username: username.present ? username.value : this.username,
    pass: pass.present ? pass.value : this.pass,
    n1: n1 ?? this.n1,
    n2: n2 ?? this.n2,
    n3: n3.present ? n3.value : this.n3,
    n4: n4.present ? n4.value : this.n4,
    birthDate: birthDate.present ? birthDate.value : this.birthDate,
    gender: gender ?? this.gender,
    phoneNumber: phoneNumber ?? this.phoneNumber,
    email: email.present ? email.value : this.email,
    course: course ?? this.course,
    paymentStatus: paymentStatus.present
        ? paymentStatus.value
        : this.paymentStatus,
    cost: cost.present ? cost.value : this.cost,
    teacherId: teacherId ?? this.teacherId,
  );
  StudentData copyWithCompanion(StudentCompanion data) {
    return StudentData(
      id: data.id.present ? data.id.value : this.id,
      username: data.username.present ? data.username.value : this.username,
      pass: data.pass.present ? data.pass.value : this.pass,
      n1: data.n1.present ? data.n1.value : this.n1,
      n2: data.n2.present ? data.n2.value : this.n2,
      n3: data.n3.present ? data.n3.value : this.n3,
      n4: data.n4.present ? data.n4.value : this.n4,
      birthDate: data.birthDate.present ? data.birthDate.value : this.birthDate,
      gender: data.gender.present ? data.gender.value : this.gender,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      email: data.email.present ? data.email.value : this.email,
      course: data.course.present ? data.course.value : this.course,
      paymentStatus: data.paymentStatus.present
          ? data.paymentStatus.value
          : this.paymentStatus,
      cost: data.cost.present ? data.cost.value : this.cost,
      teacherId: data.teacherId.present ? data.teacherId.value : this.teacherId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StudentData(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('pass: $pass, ')
          ..write('n1: $n1, ')
          ..write('n2: $n2, ')
          ..write('n3: $n3, ')
          ..write('n4: $n4, ')
          ..write('birthDate: $birthDate, ')
          ..write('gender: $gender, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('course: $course, ')
          ..write('paymentStatus: $paymentStatus, ')
          ..write('cost: $cost, ')
          ..write('teacherId: $teacherId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    username,
    pass,
    n1,
    n2,
    n3,
    n4,
    birthDate,
    gender,
    phoneNumber,
    email,
    course,
    paymentStatus,
    cost,
    teacherId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StudentData &&
          other.id == this.id &&
          other.username == this.username &&
          other.pass == this.pass &&
          other.n1 == this.n1 &&
          other.n2 == this.n2 &&
          other.n3 == this.n3 &&
          other.n4 == this.n4 &&
          other.birthDate == this.birthDate &&
          other.gender == this.gender &&
          other.phoneNumber == this.phoneNumber &&
          other.email == this.email &&
          other.course == this.course &&
          other.paymentStatus == this.paymentStatus &&
          other.cost == this.cost &&
          other.teacherId == this.teacherId);
}

class StudentCompanion extends UpdateCompanion<StudentData> {
  final Value<String?> id;
  final Value<String?> username;
  final Value<String?> pass;
  final Value<String> n1;
  final Value<String> n2;
  final Value<String?> n3;
  final Value<String?> n4;
  final Value<DateTime?> birthDate;
  final Value<String> gender;
  final Value<String> phoneNumber;
  final Value<String?> email;
  final Value<String> course;
  final Value<String?> paymentStatus;
  final Value<double?> cost;
  final Value<int> teacherId;
  final Value<int> rowid;
  const StudentCompanion({
    this.id = const Value.absent(),
    this.username = const Value.absent(),
    this.pass = const Value.absent(),
    this.n1 = const Value.absent(),
    this.n2 = const Value.absent(),
    this.n3 = const Value.absent(),
    this.n4 = const Value.absent(),
    this.birthDate = const Value.absent(),
    this.gender = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.email = const Value.absent(),
    this.course = const Value.absent(),
    this.paymentStatus = const Value.absent(),
    this.cost = const Value.absent(),
    this.teacherId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StudentCompanion.insert({
    this.id = const Value.absent(),
    this.username = const Value.absent(),
    this.pass = const Value.absent(),
    required String n1,
    required String n2,
    this.n3 = const Value.absent(),
    this.n4 = const Value.absent(),
    this.birthDate = const Value.absent(),
    required String gender,
    required String phoneNumber,
    this.email = const Value.absent(),
    required String course,
    this.paymentStatus = const Value.absent(),
    this.cost = const Value.absent(),
    required int teacherId,
    this.rowid = const Value.absent(),
  }) : n1 = Value(n1),
       n2 = Value(n2),
       gender = Value(gender),
       phoneNumber = Value(phoneNumber),
       course = Value(course),
       teacherId = Value(teacherId);
  static Insertable<StudentData> custom({
    Expression<String>? id,
    Expression<String>? username,
    Expression<String>? pass,
    Expression<String>? n1,
    Expression<String>? n2,
    Expression<String>? n3,
    Expression<String>? n4,
    Expression<DateTime>? birthDate,
    Expression<String>? gender,
    Expression<String>? phoneNumber,
    Expression<String>? email,
    Expression<String>? course,
    Expression<String>? paymentStatus,
    Expression<double>? cost,
    Expression<int>? teacherId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (username != null) 'username': username,
      if (pass != null) 'pass': pass,
      if (n1 != null) 'n1': n1,
      if (n2 != null) 'n2': n2,
      if (n3 != null) 'n3': n3,
      if (n4 != null) 'n4': n4,
      if (birthDate != null) 'birth_date': birthDate,
      if (gender != null) 'gender': gender,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (email != null) 'email': email,
      if (course != null) 'course': course,
      if (paymentStatus != null) 'payment_status': paymentStatus,
      if (cost != null) 'cost': cost,
      if (teacherId != null) 'teacher_id': teacherId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StudentCompanion copyWith({
    Value<String?>? id,
    Value<String?>? username,
    Value<String?>? pass,
    Value<String>? n1,
    Value<String>? n2,
    Value<String?>? n3,
    Value<String?>? n4,
    Value<DateTime?>? birthDate,
    Value<String>? gender,
    Value<String>? phoneNumber,
    Value<String?>? email,
    Value<String>? course,
    Value<String?>? paymentStatus,
    Value<double?>? cost,
    Value<int>? teacherId,
    Value<int>? rowid,
  }) {
    return StudentCompanion(
      id: id ?? this.id,
      username: username ?? this.username,
      pass: pass ?? this.pass,
      n1: n1 ?? this.n1,
      n2: n2 ?? this.n2,
      n3: n3 ?? this.n3,
      n4: n4 ?? this.n4,
      birthDate: birthDate ?? this.birthDate,
      gender: gender ?? this.gender,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      course: course ?? this.course,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      cost: cost ?? this.cost,
      teacherId: teacherId ?? this.teacherId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (username.present) {
      map['username'] = Variable<String>(username.value);
    }
    if (pass.present) {
      map['pass'] = Variable<String>(pass.value);
    }
    if (n1.present) {
      map['n1'] = Variable<String>(n1.value);
    }
    if (n2.present) {
      map['n2'] = Variable<String>(n2.value);
    }
    if (n3.present) {
      map['n3'] = Variable<String>(n3.value);
    }
    if (n4.present) {
      map['n4'] = Variable<String>(n4.value);
    }
    if (birthDate.present) {
      map['birth_date'] = Variable<DateTime>(birthDate.value);
    }
    if (gender.present) {
      map['gender'] = Variable<String>(gender.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (course.present) {
      map['course'] = Variable<String>(course.value);
    }
    if (paymentStatus.present) {
      map['payment_status'] = Variable<String>(paymentStatus.value);
    }
    if (cost.present) {
      map['cost'] = Variable<double>(cost.value);
    }
    if (teacherId.present) {
      map['teacher_id'] = Variable<int>(teacherId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StudentCompanion(')
          ..write('id: $id, ')
          ..write('username: $username, ')
          ..write('pass: $pass, ')
          ..write('n1: $n1, ')
          ..write('n2: $n2, ')
          ..write('n3: $n3, ')
          ..write('n4: $n4, ')
          ..write('birthDate: $birthDate, ')
          ..write('gender: $gender, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('email: $email, ')
          ..write('course: $course, ')
          ..write('paymentStatus: $paymentStatus, ')
          ..write('cost: $cost, ')
          ..write('teacherId: $teacherId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Debts extends Table with TableInfo<Debts, Debt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Debts(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idStudentMeta = const VerificationMeta(
    'idStudent',
  );
  late final GeneratedColumn<String> idStudent = GeneratedColumn<String>(
    'id_student',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _courseMeta = const VerificationMeta('course');
  late final GeneratedColumn<String> course = GeneratedColumn<String>(
    'course',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _totalAmountMeta = const VerificationMeta(
    'totalAmount',
  );
  late final GeneratedColumn<double> totalAmount = GeneratedColumn<double>(
    'total_amount',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _amountPaidMeta = const VerificationMeta(
    'amountPaid',
  );
  late final GeneratedColumn<double> amountPaid = GeneratedColumn<double>(
    'amount_paid',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _balanceMeta = const VerificationMeta(
    'balance',
  );
  late final GeneratedColumn<double> balance = GeneratedColumn<double>(
    'balance',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _descreptionMeta = const VerificationMeta(
    'descreption',
  );
  late final GeneratedColumn<String> descreption = GeneratedColumn<String>(
    'descreption',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    idStudent,
    course,
    totalAmount,
    amountPaid,
    balance,
    descreption,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'debts';
  @override
  VerificationContext validateIntegrity(
    Insertable<Debt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id_student')) {
      context.handle(
        _idStudentMeta,
        idStudent.isAcceptableOrUnknown(data['id_student']!, _idStudentMeta),
      );
    } else if (isInserting) {
      context.missing(_idStudentMeta);
    }
    if (data.containsKey('course')) {
      context.handle(
        _courseMeta,
        course.isAcceptableOrUnknown(data['course']!, _courseMeta),
      );
    } else if (isInserting) {
      context.missing(_courseMeta);
    }
    if (data.containsKey('total_amount')) {
      context.handle(
        _totalAmountMeta,
        totalAmount.isAcceptableOrUnknown(
          data['total_amount']!,
          _totalAmountMeta,
        ),
      );
    }
    if (data.containsKey('amount_paid')) {
      context.handle(
        _amountPaidMeta,
        amountPaid.isAcceptableOrUnknown(data['amount_paid']!, _amountPaidMeta),
      );
    }
    if (data.containsKey('balance')) {
      context.handle(
        _balanceMeta,
        balance.isAcceptableOrUnknown(data['balance']!, _balanceMeta),
      );
    }
    if (data.containsKey('descreption')) {
      context.handle(
        _descreptionMeta,
        descreption.isAcceptableOrUnknown(
          data['descreption']!,
          _descreptionMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => const {};
  @override
  Debt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Debt(
      idStudent: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id_student'],
      )!,
      course: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course'],
      )!,
      totalAmount: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}total_amount'],
      ),
      amountPaid: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}amount_paid'],
      ),
      balance: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}balance'],
      ),
      descreption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}descreption'],
      ),
    );
  }

  @override
  Debts createAlias(String alias) {
    return Debts(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'FOREIGN KEY(id_student)REFERENCES student(id)',
    'FOREIGN KEY(course)REFERENCES courses(course)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class Debt extends DataClass implements Insertable<Debt> {
  final String idStudent;
  final String course;
  final double? totalAmount;
  final double? amountPaid;
  final double? balance;
  final String? descreption;
  const Debt({
    required this.idStudent,
    required this.course,
    this.totalAmount,
    this.amountPaid,
    this.balance,
    this.descreption,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id_student'] = Variable<String>(idStudent);
    map['course'] = Variable<String>(course);
    if (!nullToAbsent || totalAmount != null) {
      map['total_amount'] = Variable<double>(totalAmount);
    }
    if (!nullToAbsent || amountPaid != null) {
      map['amount_paid'] = Variable<double>(amountPaid);
    }
    if (!nullToAbsent || balance != null) {
      map['balance'] = Variable<double>(balance);
    }
    if (!nullToAbsent || descreption != null) {
      map['descreption'] = Variable<String>(descreption);
    }
    return map;
  }

  DebtsCompanion toCompanion(bool nullToAbsent) {
    return DebtsCompanion(
      idStudent: Value(idStudent),
      course: Value(course),
      totalAmount: totalAmount == null && nullToAbsent
          ? const Value.absent()
          : Value(totalAmount),
      amountPaid: amountPaid == null && nullToAbsent
          ? const Value.absent()
          : Value(amountPaid),
      balance: balance == null && nullToAbsent
          ? const Value.absent()
          : Value(balance),
      descreption: descreption == null && nullToAbsent
          ? const Value.absent()
          : Value(descreption),
    );
  }

  factory Debt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Debt(
      idStudent: serializer.fromJson<String>(json['id_student']),
      course: serializer.fromJson<String>(json['course']),
      totalAmount: serializer.fromJson<double?>(json['total_amount']),
      amountPaid: serializer.fromJson<double?>(json['amount_paid']),
      balance: serializer.fromJson<double?>(json['balance']),
      descreption: serializer.fromJson<String?>(json['descreption']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id_student': serializer.toJson<String>(idStudent),
      'course': serializer.toJson<String>(course),
      'total_amount': serializer.toJson<double?>(totalAmount),
      'amount_paid': serializer.toJson<double?>(amountPaid),
      'balance': serializer.toJson<double?>(balance),
      'descreption': serializer.toJson<String?>(descreption),
    };
  }

  Debt copyWith({
    String? idStudent,
    String? course,
    Value<double?> totalAmount = const Value.absent(),
    Value<double?> amountPaid = const Value.absent(),
    Value<double?> balance = const Value.absent(),
    Value<String?> descreption = const Value.absent(),
  }) => Debt(
    idStudent: idStudent ?? this.idStudent,
    course: course ?? this.course,
    totalAmount: totalAmount.present ? totalAmount.value : this.totalAmount,
    amountPaid: amountPaid.present ? amountPaid.value : this.amountPaid,
    balance: balance.present ? balance.value : this.balance,
    descreption: descreption.present ? descreption.value : this.descreption,
  );
  Debt copyWithCompanion(DebtsCompanion data) {
    return Debt(
      idStudent: data.idStudent.present ? data.idStudent.value : this.idStudent,
      course: data.course.present ? data.course.value : this.course,
      totalAmount: data.totalAmount.present
          ? data.totalAmount.value
          : this.totalAmount,
      amountPaid: data.amountPaid.present
          ? data.amountPaid.value
          : this.amountPaid,
      balance: data.balance.present ? data.balance.value : this.balance,
      descreption: data.descreption.present
          ? data.descreption.value
          : this.descreption,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Debt(')
          ..write('idStudent: $idStudent, ')
          ..write('course: $course, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('amountPaid: $amountPaid, ')
          ..write('balance: $balance, ')
          ..write('descreption: $descreption')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    idStudent,
    course,
    totalAmount,
    amountPaid,
    balance,
    descreption,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Debt &&
          other.idStudent == this.idStudent &&
          other.course == this.course &&
          other.totalAmount == this.totalAmount &&
          other.amountPaid == this.amountPaid &&
          other.balance == this.balance &&
          other.descreption == this.descreption);
}

class DebtsCompanion extends UpdateCompanion<Debt> {
  final Value<String> idStudent;
  final Value<String> course;
  final Value<double?> totalAmount;
  final Value<double?> amountPaid;
  final Value<double?> balance;
  final Value<String?> descreption;
  final Value<int> rowid;
  const DebtsCompanion({
    this.idStudent = const Value.absent(),
    this.course = const Value.absent(),
    this.totalAmount = const Value.absent(),
    this.amountPaid = const Value.absent(),
    this.balance = const Value.absent(),
    this.descreption = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DebtsCompanion.insert({
    required String idStudent,
    required String course,
    this.totalAmount = const Value.absent(),
    this.amountPaid = const Value.absent(),
    this.balance = const Value.absent(),
    this.descreption = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : idStudent = Value(idStudent),
       course = Value(course);
  static Insertable<Debt> custom({
    Expression<String>? idStudent,
    Expression<String>? course,
    Expression<double>? totalAmount,
    Expression<double>? amountPaid,
    Expression<double>? balance,
    Expression<String>? descreption,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (idStudent != null) 'id_student': idStudent,
      if (course != null) 'course': course,
      if (totalAmount != null) 'total_amount': totalAmount,
      if (amountPaid != null) 'amount_paid': amountPaid,
      if (balance != null) 'balance': balance,
      if (descreption != null) 'descreption': descreption,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DebtsCompanion copyWith({
    Value<String>? idStudent,
    Value<String>? course,
    Value<double?>? totalAmount,
    Value<double?>? amountPaid,
    Value<double?>? balance,
    Value<String?>? descreption,
    Value<int>? rowid,
  }) {
    return DebtsCompanion(
      idStudent: idStudent ?? this.idStudent,
      course: course ?? this.course,
      totalAmount: totalAmount ?? this.totalAmount,
      amountPaid: amountPaid ?? this.amountPaid,
      balance: balance ?? this.balance,
      descreption: descreption ?? this.descreption,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (idStudent.present) {
      map['id_student'] = Variable<String>(idStudent.value);
    }
    if (course.present) {
      map['course'] = Variable<String>(course.value);
    }
    if (totalAmount.present) {
      map['total_amount'] = Variable<double>(totalAmount.value);
    }
    if (amountPaid.present) {
      map['amount_paid'] = Variable<double>(amountPaid.value);
    }
    if (balance.present) {
      map['balance'] = Variable<double>(balance.value);
    }
    if (descreption.present) {
      map['descreption'] = Variable<String>(descreption.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DebtsCompanion(')
          ..write('idStudent: $idStudent, ')
          ..write('course: $course, ')
          ..write('totalAmount: $totalAmount, ')
          ..write('amountPaid: $amountPaid, ')
          ..write('balance: $balance, ')
          ..write('descreption: $descreption, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Revenue extends Table with TableInfo<Revenue, RevenueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Revenue(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _serialNumberMeta = const VerificationMeta(
    'serialNumber',
  );
  late final GeneratedColumn<int> serialNumber = GeneratedColumn<int>(
    'serial_number',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _studentIDMeta = const VerificationMeta(
    'studentID',
  );
  late final GeneratedColumn<String> studentID = GeneratedColumn<String>(
    'studentID',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _transactionDateMeta = const VerificationMeta(
    'transactionDate',
  );
  late final GeneratedColumn<DateTime> transactionDate =
      GeneratedColumn<DateTime>(
        'transaction_date',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL',
      );
  static const VerificationMeta _phoneNumberMeta = const VerificationMeta(
    'phoneNumber',
  );
  late final GeneratedColumn<String> phoneNumber = GeneratedColumn<String>(
    'phone_number',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _coursepkMeta = const VerificationMeta(
    'coursepk',
  );
  late final GeneratedColumn<String> coursepk = GeneratedColumn<String>(
    'coursepk',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL',
  );
  static const VerificationMeta _bankTransferMeta = const VerificationMeta(
    'bankTransfer',
  );
  late final GeneratedColumn<double> bankTransfer = GeneratedColumn<double>(
    'bank_transfer',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _cashMeta = const VerificationMeta('cash');
  late final GeneratedColumn<double> cash = GeneratedColumn<double>(
    'cash',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _posCardMeta = const VerificationMeta(
    'posCard',
  );
  late final GeneratedColumn<double> posCard = GeneratedColumn<double>(
    'pos_card',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _notesMeta = const VerificationMeta('notes');
  late final GeneratedColumn<String> notes = GeneratedColumn<String>(
    'notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  @override
  List<GeneratedColumn> get $columns => [
    serialNumber,
    studentID,
    transactionDate,
    phoneNumber,
    coursepk,
    bankTransfer,
    cash,
    posCard,
    notes,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'revenue';
  @override
  VerificationContext validateIntegrity(
    Insertable<RevenueData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('serial_number')) {
      context.handle(
        _serialNumberMeta,
        serialNumber.isAcceptableOrUnknown(
          data['serial_number']!,
          _serialNumberMeta,
        ),
      );
    }
    if (data.containsKey('studentID')) {
      context.handle(
        _studentIDMeta,
        studentID.isAcceptableOrUnknown(data['studentID']!, _studentIDMeta),
      );
    } else if (isInserting) {
      context.missing(_studentIDMeta);
    }
    if (data.containsKey('transaction_date')) {
      context.handle(
        _transactionDateMeta,
        transactionDate.isAcceptableOrUnknown(
          data['transaction_date']!,
          _transactionDateMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_transactionDateMeta);
    }
    if (data.containsKey('phone_number')) {
      context.handle(
        _phoneNumberMeta,
        phoneNumber.isAcceptableOrUnknown(
          data['phone_number']!,
          _phoneNumberMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_phoneNumberMeta);
    }
    if (data.containsKey('coursepk')) {
      context.handle(
        _coursepkMeta,
        coursepk.isAcceptableOrUnknown(data['coursepk']!, _coursepkMeta),
      );
    } else if (isInserting) {
      context.missing(_coursepkMeta);
    }
    if (data.containsKey('bank_transfer')) {
      context.handle(
        _bankTransferMeta,
        bankTransfer.isAcceptableOrUnknown(
          data['bank_transfer']!,
          _bankTransferMeta,
        ),
      );
    }
    if (data.containsKey('cash')) {
      context.handle(
        _cashMeta,
        cash.isAcceptableOrUnknown(data['cash']!, _cashMeta),
      );
    }
    if (data.containsKey('pos_card')) {
      context.handle(
        _posCardMeta,
        posCard.isAcceptableOrUnknown(data['pos_card']!, _posCardMeta),
      );
    }
    if (data.containsKey('notes')) {
      context.handle(
        _notesMeta,
        notes.isAcceptableOrUnknown(data['notes']!, _notesMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {serialNumber};
  @override
  RevenueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return RevenueData(
      serialNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}serial_number'],
      )!,
      studentID: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}studentID'],
      )!,
      transactionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}transaction_date'],
      )!,
      phoneNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}phone_number'],
      )!,
      coursepk: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}coursepk'],
      )!,
      bankTransfer: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}bank_transfer'],
      ),
      cash: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}cash'],
      ),
      posCard: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}pos_card'],
      ),
      notes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}notes'],
      ),
    );
  }

  @override
  Revenue createAlias(String alias) {
    return Revenue(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'FOREIGN KEY(studentID)REFERENCES student(id)',
    'FOREIGN KEY(coursepk)REFERENCES courses(course)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class RevenueData extends DataClass implements Insertable<RevenueData> {
  final int serialNumber;

  /// ✅ INTEGER بدل INT
  final String studentID;
  final DateTime transactionDate;
  final String phoneNumber;
  final String coursepk;
  final double? bankTransfer;
  final double? cash;
  final double? posCard;
  final String? notes;
  const RevenueData({
    required this.serialNumber,
    required this.studentID,
    required this.transactionDate,
    required this.phoneNumber,
    required this.coursepk,
    this.bankTransfer,
    this.cash,
    this.posCard,
    this.notes,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['serial_number'] = Variable<int>(serialNumber);
    map['studentID'] = Variable<String>(studentID);
    map['transaction_date'] = Variable<DateTime>(transactionDate);
    map['phone_number'] = Variable<String>(phoneNumber);
    map['coursepk'] = Variable<String>(coursepk);
    if (!nullToAbsent || bankTransfer != null) {
      map['bank_transfer'] = Variable<double>(bankTransfer);
    }
    if (!nullToAbsent || cash != null) {
      map['cash'] = Variable<double>(cash);
    }
    if (!nullToAbsent || posCard != null) {
      map['pos_card'] = Variable<double>(posCard);
    }
    if (!nullToAbsent || notes != null) {
      map['notes'] = Variable<String>(notes);
    }
    return map;
  }

  RevenueCompanion toCompanion(bool nullToAbsent) {
    return RevenueCompanion(
      serialNumber: Value(serialNumber),
      studentID: Value(studentID),
      transactionDate: Value(transactionDate),
      phoneNumber: Value(phoneNumber),
      coursepk: Value(coursepk),
      bankTransfer: bankTransfer == null && nullToAbsent
          ? const Value.absent()
          : Value(bankTransfer),
      cash: cash == null && nullToAbsent ? const Value.absent() : Value(cash),
      posCard: posCard == null && nullToAbsent
          ? const Value.absent()
          : Value(posCard),
      notes: notes == null && nullToAbsent
          ? const Value.absent()
          : Value(notes),
    );
  }

  factory RevenueData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return RevenueData(
      serialNumber: serializer.fromJson<int>(json['serial_number']),
      studentID: serializer.fromJson<String>(json['studentID']),
      transactionDate: serializer.fromJson<DateTime>(json['transaction_date']),
      phoneNumber: serializer.fromJson<String>(json['phone_number']),
      coursepk: serializer.fromJson<String>(json['coursepk']),
      bankTransfer: serializer.fromJson<double?>(json['bank_transfer']),
      cash: serializer.fromJson<double?>(json['cash']),
      posCard: serializer.fromJson<double?>(json['pos_card']),
      notes: serializer.fromJson<String?>(json['notes']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'serial_number': serializer.toJson<int>(serialNumber),
      'studentID': serializer.toJson<String>(studentID),
      'transaction_date': serializer.toJson<DateTime>(transactionDate),
      'phone_number': serializer.toJson<String>(phoneNumber),
      'coursepk': serializer.toJson<String>(coursepk),
      'bank_transfer': serializer.toJson<double?>(bankTransfer),
      'cash': serializer.toJson<double?>(cash),
      'pos_card': serializer.toJson<double?>(posCard),
      'notes': serializer.toJson<String?>(notes),
    };
  }

  RevenueData copyWith({
    int? serialNumber,
    String? studentID,
    DateTime? transactionDate,
    String? phoneNumber,
    String? coursepk,
    Value<double?> bankTransfer = const Value.absent(),
    Value<double?> cash = const Value.absent(),
    Value<double?> posCard = const Value.absent(),
    Value<String?> notes = const Value.absent(),
  }) => RevenueData(
    serialNumber: serialNumber ?? this.serialNumber,
    studentID: studentID ?? this.studentID,
    transactionDate: transactionDate ?? this.transactionDate,
    phoneNumber: phoneNumber ?? this.phoneNumber,
    coursepk: coursepk ?? this.coursepk,
    bankTransfer: bankTransfer.present ? bankTransfer.value : this.bankTransfer,
    cash: cash.present ? cash.value : this.cash,
    posCard: posCard.present ? posCard.value : this.posCard,
    notes: notes.present ? notes.value : this.notes,
  );
  RevenueData copyWithCompanion(RevenueCompanion data) {
    return RevenueData(
      serialNumber: data.serialNumber.present
          ? data.serialNumber.value
          : this.serialNumber,
      studentID: data.studentID.present ? data.studentID.value : this.studentID,
      transactionDate: data.transactionDate.present
          ? data.transactionDate.value
          : this.transactionDate,
      phoneNumber: data.phoneNumber.present
          ? data.phoneNumber.value
          : this.phoneNumber,
      coursepk: data.coursepk.present ? data.coursepk.value : this.coursepk,
      bankTransfer: data.bankTransfer.present
          ? data.bankTransfer.value
          : this.bankTransfer,
      cash: data.cash.present ? data.cash.value : this.cash,
      posCard: data.posCard.present ? data.posCard.value : this.posCard,
      notes: data.notes.present ? data.notes.value : this.notes,
    );
  }

  @override
  String toString() {
    return (StringBuffer('RevenueData(')
          ..write('serialNumber: $serialNumber, ')
          ..write('studentID: $studentID, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('coursepk: $coursepk, ')
          ..write('bankTransfer: $bankTransfer, ')
          ..write('cash: $cash, ')
          ..write('posCard: $posCard, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    serialNumber,
    studentID,
    transactionDate,
    phoneNumber,
    coursepk,
    bankTransfer,
    cash,
    posCard,
    notes,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is RevenueData &&
          other.serialNumber == this.serialNumber &&
          other.studentID == this.studentID &&
          other.transactionDate == this.transactionDate &&
          other.phoneNumber == this.phoneNumber &&
          other.coursepk == this.coursepk &&
          other.bankTransfer == this.bankTransfer &&
          other.cash == this.cash &&
          other.posCard == this.posCard &&
          other.notes == this.notes);
}

class RevenueCompanion extends UpdateCompanion<RevenueData> {
  final Value<int> serialNumber;
  final Value<String> studentID;
  final Value<DateTime> transactionDate;
  final Value<String> phoneNumber;
  final Value<String> coursepk;
  final Value<double?> bankTransfer;
  final Value<double?> cash;
  final Value<double?> posCard;
  final Value<String?> notes;
  const RevenueCompanion({
    this.serialNumber = const Value.absent(),
    this.studentID = const Value.absent(),
    this.transactionDate = const Value.absent(),
    this.phoneNumber = const Value.absent(),
    this.coursepk = const Value.absent(),
    this.bankTransfer = const Value.absent(),
    this.cash = const Value.absent(),
    this.posCard = const Value.absent(),
    this.notes = const Value.absent(),
  });
  RevenueCompanion.insert({
    this.serialNumber = const Value.absent(),
    required String studentID,
    required DateTime transactionDate,
    required String phoneNumber,
    required String coursepk,
    this.bankTransfer = const Value.absent(),
    this.cash = const Value.absent(),
    this.posCard = const Value.absent(),
    this.notes = const Value.absent(),
  }) : studentID = Value(studentID),
       transactionDate = Value(transactionDate),
       phoneNumber = Value(phoneNumber),
       coursepk = Value(coursepk);
  static Insertable<RevenueData> custom({
    Expression<int>? serialNumber,
    Expression<String>? studentID,
    Expression<DateTime>? transactionDate,
    Expression<String>? phoneNumber,
    Expression<String>? coursepk,
    Expression<double>? bankTransfer,
    Expression<double>? cash,
    Expression<double>? posCard,
    Expression<String>? notes,
  }) {
    return RawValuesInsertable({
      if (serialNumber != null) 'serial_number': serialNumber,
      if (studentID != null) 'studentID': studentID,
      if (transactionDate != null) 'transaction_date': transactionDate,
      if (phoneNumber != null) 'phone_number': phoneNumber,
      if (coursepk != null) 'coursepk': coursepk,
      if (bankTransfer != null) 'bank_transfer': bankTransfer,
      if (cash != null) 'cash': cash,
      if (posCard != null) 'pos_card': posCard,
      if (notes != null) 'notes': notes,
    });
  }

  RevenueCompanion copyWith({
    Value<int>? serialNumber,
    Value<String>? studentID,
    Value<DateTime>? transactionDate,
    Value<String>? phoneNumber,
    Value<String>? coursepk,
    Value<double?>? bankTransfer,
    Value<double?>? cash,
    Value<double?>? posCard,
    Value<String?>? notes,
  }) {
    return RevenueCompanion(
      serialNumber: serialNumber ?? this.serialNumber,
      studentID: studentID ?? this.studentID,
      transactionDate: transactionDate ?? this.transactionDate,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      coursepk: coursepk ?? this.coursepk,
      bankTransfer: bankTransfer ?? this.bankTransfer,
      cash: cash ?? this.cash,
      posCard: posCard ?? this.posCard,
      notes: notes ?? this.notes,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (serialNumber.present) {
      map['serial_number'] = Variable<int>(serialNumber.value);
    }
    if (studentID.present) {
      map['studentID'] = Variable<String>(studentID.value);
    }
    if (transactionDate.present) {
      map['transaction_date'] = Variable<DateTime>(transactionDate.value);
    }
    if (phoneNumber.present) {
      map['phone_number'] = Variable<String>(phoneNumber.value);
    }
    if (coursepk.present) {
      map['coursepk'] = Variable<String>(coursepk.value);
    }
    if (bankTransfer.present) {
      map['bank_transfer'] = Variable<double>(bankTransfer.value);
    }
    if (cash.present) {
      map['cash'] = Variable<double>(cash.value);
    }
    if (posCard.present) {
      map['pos_card'] = Variable<double>(posCard.value);
    }
    if (notes.present) {
      map['notes'] = Variable<String>(notes.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RevenueCompanion(')
          ..write('serialNumber: $serialNumber, ')
          ..write('studentID: $studentID, ')
          ..write('transactionDate: $transactionDate, ')
          ..write('phoneNumber: $phoneNumber, ')
          ..write('coursepk: $coursepk, ')
          ..write('bankTransfer: $bankTransfer, ')
          ..write('cash: $cash, ')
          ..write('posCard: $posCard, ')
          ..write('notes: $notes')
          ..write(')'))
        .toString();
  }
}

class Expenses extends Table with TableInfo<Expenses, Expense> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Expenses(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _serialNumberMeta = const VerificationMeta(
    'serialNumber',
  );
  late final GeneratedColumn<int> serialNumber = GeneratedColumn<int>(
    'serial_number',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'PRIMARY KEY AUTOINCREMENT',
  );
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _expenseTransferMeta = const VerificationMeta(
    'expenseTransfer',
  );
  late final GeneratedColumn<double> expenseTransfer = GeneratedColumn<double>(
    'expense_transfer',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _expenseCashMeta = const VerificationMeta(
    'expenseCash',
  );
  late final GeneratedColumn<double> expenseCash = GeneratedColumn<double>(
    'expense_cash',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _expenseCardMeta = const VerificationMeta(
    'expenseCard',
  );
  late final GeneratedColumn<double> expenseCard = GeneratedColumn<double>(
    'expense_card',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _expenseNotesMeta = const VerificationMeta(
    'expenseNotes',
  );
  late final GeneratedColumn<String> expenseNotes = GeneratedColumn<String>(
    'expense_notes',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _transactionDateMeta = const VerificationMeta(
    'transactionDate',
  );
  late final GeneratedColumn<DateTime> transactionDate =
      GeneratedColumn<DateTime>(
        'transaction_date',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  @override
  List<GeneratedColumn> get $columns => [
    serialNumber,
    description,
    expenseTransfer,
    expenseCash,
    expenseCard,
    expenseNotes,
    transactionDate,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'expenses';
  @override
  VerificationContext validateIntegrity(
    Insertable<Expense> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('serial_number')) {
      context.handle(
        _serialNumberMeta,
        serialNumber.isAcceptableOrUnknown(
          data['serial_number']!,
          _serialNumberMeta,
        ),
      );
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('expense_transfer')) {
      context.handle(
        _expenseTransferMeta,
        expenseTransfer.isAcceptableOrUnknown(
          data['expense_transfer']!,
          _expenseTransferMeta,
        ),
      );
    }
    if (data.containsKey('expense_cash')) {
      context.handle(
        _expenseCashMeta,
        expenseCash.isAcceptableOrUnknown(
          data['expense_cash']!,
          _expenseCashMeta,
        ),
      );
    }
    if (data.containsKey('expense_card')) {
      context.handle(
        _expenseCardMeta,
        expenseCard.isAcceptableOrUnknown(
          data['expense_card']!,
          _expenseCardMeta,
        ),
      );
    }
    if (data.containsKey('expense_notes')) {
      context.handle(
        _expenseNotesMeta,
        expenseNotes.isAcceptableOrUnknown(
          data['expense_notes']!,
          _expenseNotesMeta,
        ),
      );
    }
    if (data.containsKey('transaction_date')) {
      context.handle(
        _transactionDateMeta,
        transactionDate.isAcceptableOrUnknown(
          data['transaction_date']!,
          _transactionDateMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {serialNumber};
  @override
  Expense map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Expense(
      serialNumber: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}serial_number'],
      )!,
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      expenseTransfer: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}expense_transfer'],
      ),
      expenseCash: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}expense_cash'],
      ),
      expenseCard: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}expense_card'],
      ),
      expenseNotes: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}expense_notes'],
      ),
      transactionDate: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}transaction_date'],
      ),
    );
  }

  @override
  Expenses createAlias(String alias) {
    return Expenses(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class Expense extends DataClass implements Insertable<Expense> {
  final int serialNumber;

  /// ✅ INTEGER بدل INT
  final String? description;
  final double? expenseTransfer;
  final double? expenseCash;
  final double? expenseCard;
  final String? expenseNotes;
  final DateTime? transactionDate;
  const Expense({
    required this.serialNumber,
    this.description,
    this.expenseTransfer,
    this.expenseCash,
    this.expenseCard,
    this.expenseNotes,
    this.transactionDate,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['serial_number'] = Variable<int>(serialNumber);
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || expenseTransfer != null) {
      map['expense_transfer'] = Variable<double>(expenseTransfer);
    }
    if (!nullToAbsent || expenseCash != null) {
      map['expense_cash'] = Variable<double>(expenseCash);
    }
    if (!nullToAbsent || expenseCard != null) {
      map['expense_card'] = Variable<double>(expenseCard);
    }
    if (!nullToAbsent || expenseNotes != null) {
      map['expense_notes'] = Variable<String>(expenseNotes);
    }
    if (!nullToAbsent || transactionDate != null) {
      map['transaction_date'] = Variable<DateTime>(transactionDate);
    }
    return map;
  }

  ExpensesCompanion toCompanion(bool nullToAbsent) {
    return ExpensesCompanion(
      serialNumber: Value(serialNumber),
      description: description == null && nullToAbsent
          ? const Value.absent()
          : Value(description),
      expenseTransfer: expenseTransfer == null && nullToAbsent
          ? const Value.absent()
          : Value(expenseTransfer),
      expenseCash: expenseCash == null && nullToAbsent
          ? const Value.absent()
          : Value(expenseCash),
      expenseCard: expenseCard == null && nullToAbsent
          ? const Value.absent()
          : Value(expenseCard),
      expenseNotes: expenseNotes == null && nullToAbsent
          ? const Value.absent()
          : Value(expenseNotes),
      transactionDate: transactionDate == null && nullToAbsent
          ? const Value.absent()
          : Value(transactionDate),
    );
  }

  factory Expense.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Expense(
      serialNumber: serializer.fromJson<int>(json['serial_number']),
      description: serializer.fromJson<String?>(json['description']),
      expenseTransfer: serializer.fromJson<double?>(json['expense_transfer']),
      expenseCash: serializer.fromJson<double?>(json['expense_cash']),
      expenseCard: serializer.fromJson<double?>(json['expense_card']),
      expenseNotes: serializer.fromJson<String?>(json['expense_notes']),
      transactionDate: serializer.fromJson<DateTime?>(json['transaction_date']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'serial_number': serializer.toJson<int>(serialNumber),
      'description': serializer.toJson<String?>(description),
      'expense_transfer': serializer.toJson<double?>(expenseTransfer),
      'expense_cash': serializer.toJson<double?>(expenseCash),
      'expense_card': serializer.toJson<double?>(expenseCard),
      'expense_notes': serializer.toJson<String?>(expenseNotes),
      'transaction_date': serializer.toJson<DateTime?>(transactionDate),
    };
  }

  Expense copyWith({
    int? serialNumber,
    Value<String?> description = const Value.absent(),
    Value<double?> expenseTransfer = const Value.absent(),
    Value<double?> expenseCash = const Value.absent(),
    Value<double?> expenseCard = const Value.absent(),
    Value<String?> expenseNotes = const Value.absent(),
    Value<DateTime?> transactionDate = const Value.absent(),
  }) => Expense(
    serialNumber: serialNumber ?? this.serialNumber,
    description: description.present ? description.value : this.description,
    expenseTransfer: expenseTransfer.present
        ? expenseTransfer.value
        : this.expenseTransfer,
    expenseCash: expenseCash.present ? expenseCash.value : this.expenseCash,
    expenseCard: expenseCard.present ? expenseCard.value : this.expenseCard,
    expenseNotes: expenseNotes.present ? expenseNotes.value : this.expenseNotes,
    transactionDate: transactionDate.present
        ? transactionDate.value
        : this.transactionDate,
  );
  Expense copyWithCompanion(ExpensesCompanion data) {
    return Expense(
      serialNumber: data.serialNumber.present
          ? data.serialNumber.value
          : this.serialNumber,
      description: data.description.present
          ? data.description.value
          : this.description,
      expenseTransfer: data.expenseTransfer.present
          ? data.expenseTransfer.value
          : this.expenseTransfer,
      expenseCash: data.expenseCash.present
          ? data.expenseCash.value
          : this.expenseCash,
      expenseCard: data.expenseCard.present
          ? data.expenseCard.value
          : this.expenseCard,
      expenseNotes: data.expenseNotes.present
          ? data.expenseNotes.value
          : this.expenseNotes,
      transactionDate: data.transactionDate.present
          ? data.transactionDate.value
          : this.transactionDate,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Expense(')
          ..write('serialNumber: $serialNumber, ')
          ..write('description: $description, ')
          ..write('expenseTransfer: $expenseTransfer, ')
          ..write('expenseCash: $expenseCash, ')
          ..write('expenseCard: $expenseCard, ')
          ..write('expenseNotes: $expenseNotes, ')
          ..write('transactionDate: $transactionDate')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    serialNumber,
    description,
    expenseTransfer,
    expenseCash,
    expenseCard,
    expenseNotes,
    transactionDate,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Expense &&
          other.serialNumber == this.serialNumber &&
          other.description == this.description &&
          other.expenseTransfer == this.expenseTransfer &&
          other.expenseCash == this.expenseCash &&
          other.expenseCard == this.expenseCard &&
          other.expenseNotes == this.expenseNotes &&
          other.transactionDate == this.transactionDate);
}

class ExpensesCompanion extends UpdateCompanion<Expense> {
  final Value<int> serialNumber;
  final Value<String?> description;
  final Value<double?> expenseTransfer;
  final Value<double?> expenseCash;
  final Value<double?> expenseCard;
  final Value<String?> expenseNotes;
  final Value<DateTime?> transactionDate;
  const ExpensesCompanion({
    this.serialNumber = const Value.absent(),
    this.description = const Value.absent(),
    this.expenseTransfer = const Value.absent(),
    this.expenseCash = const Value.absent(),
    this.expenseCard = const Value.absent(),
    this.expenseNotes = const Value.absent(),
    this.transactionDate = const Value.absent(),
  });
  ExpensesCompanion.insert({
    this.serialNumber = const Value.absent(),
    this.description = const Value.absent(),
    this.expenseTransfer = const Value.absent(),
    this.expenseCash = const Value.absent(),
    this.expenseCard = const Value.absent(),
    this.expenseNotes = const Value.absent(),
    this.transactionDate = const Value.absent(),
  });
  static Insertable<Expense> custom({
    Expression<int>? serialNumber,
    Expression<String>? description,
    Expression<double>? expenseTransfer,
    Expression<double>? expenseCash,
    Expression<double>? expenseCard,
    Expression<String>? expenseNotes,
    Expression<DateTime>? transactionDate,
  }) {
    return RawValuesInsertable({
      if (serialNumber != null) 'serial_number': serialNumber,
      if (description != null) 'description': description,
      if (expenseTransfer != null) 'expense_transfer': expenseTransfer,
      if (expenseCash != null) 'expense_cash': expenseCash,
      if (expenseCard != null) 'expense_card': expenseCard,
      if (expenseNotes != null) 'expense_notes': expenseNotes,
      if (transactionDate != null) 'transaction_date': transactionDate,
    });
  }

  ExpensesCompanion copyWith({
    Value<int>? serialNumber,
    Value<String?>? description,
    Value<double?>? expenseTransfer,
    Value<double?>? expenseCash,
    Value<double?>? expenseCard,
    Value<String?>? expenseNotes,
    Value<DateTime?>? transactionDate,
  }) {
    return ExpensesCompanion(
      serialNumber: serialNumber ?? this.serialNumber,
      description: description ?? this.description,
      expenseTransfer: expenseTransfer ?? this.expenseTransfer,
      expenseCash: expenseCash ?? this.expenseCash,
      expenseCard: expenseCard ?? this.expenseCard,
      expenseNotes: expenseNotes ?? this.expenseNotes,
      transactionDate: transactionDate ?? this.transactionDate,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (serialNumber.present) {
      map['serial_number'] = Variable<int>(serialNumber.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (expenseTransfer.present) {
      map['expense_transfer'] = Variable<double>(expenseTransfer.value);
    }
    if (expenseCash.present) {
      map['expense_cash'] = Variable<double>(expenseCash.value);
    }
    if (expenseCard.present) {
      map['expense_card'] = Variable<double>(expenseCard.value);
    }
    if (expenseNotes.present) {
      map['expense_notes'] = Variable<String>(expenseNotes.value);
    }
    if (transactionDate.present) {
      map['transaction_date'] = Variable<DateTime>(transactionDate.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ExpensesCompanion(')
          ..write('serialNumber: $serialNumber, ')
          ..write('description: $description, ')
          ..write('expenseTransfer: $expenseTransfer, ')
          ..write('expenseCash: $expenseCash, ')
          ..write('expenseCard: $expenseCard, ')
          ..write('expenseNotes: $expenseNotes, ')
          ..write('transactionDate: $transactionDate')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final Courses courses = Courses(this);
  late final Teachers teachers = Teachers(this);
  late final Classes classes = Classes(this);
  late final Student student = Student(this);
  late final Debts debts = Debts(this);
  late final Revenue revenue = Revenue(this);
  late final Expenses expenses = Expenses(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    courses,
    teachers,
    classes,
    student,
    debts,
    revenue,
    expenses,
  ];
}

typedef $CoursesCreateCompanionBuilder =
    CoursesCompanion Function({
      required String course,
      required int dayCourse,
      required double price,
      Value<String?> descreption,
      Value<int> rowid,
    });
typedef $CoursesUpdateCompanionBuilder =
    CoursesCompanion Function({
      Value<String> course,
      Value<int> dayCourse,
      Value<double> price,
      Value<String?> descreption,
      Value<int> rowid,
    });

class $CoursesFilterComposer extends Composer<_$AppDatabase, Courses> {
  $CoursesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get course => $composableBuilder(
    column: $table.course,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dayCourse => $composableBuilder(
    column: $table.dayCourse,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descreption => $composableBuilder(
    column: $table.descreption,
    builder: (column) => ColumnFilters(column),
  );
}

class $CoursesOrderingComposer extends Composer<_$AppDatabase, Courses> {
  $CoursesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get course => $composableBuilder(
    column: $table.course,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dayCourse => $composableBuilder(
    column: $table.dayCourse,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get price => $composableBuilder(
    column: $table.price,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descreption => $composableBuilder(
    column: $table.descreption,
    builder: (column) => ColumnOrderings(column),
  );
}

class $CoursesAnnotationComposer extends Composer<_$AppDatabase, Courses> {
  $CoursesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get course =>
      $composableBuilder(column: $table.course, builder: (column) => column);

  GeneratedColumn<int> get dayCourse =>
      $composableBuilder(column: $table.dayCourse, builder: (column) => column);

  GeneratedColumn<double> get price =>
      $composableBuilder(column: $table.price, builder: (column) => column);

  GeneratedColumn<String> get descreption => $composableBuilder(
    column: $table.descreption,
    builder: (column) => column,
  );
}

class $CoursesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Courses,
          Course,
          $CoursesFilterComposer,
          $CoursesOrderingComposer,
          $CoursesAnnotationComposer,
          $CoursesCreateCompanionBuilder,
          $CoursesUpdateCompanionBuilder,
          (Course, BaseReferences<_$AppDatabase, Courses, Course>),
          Course,
          PrefetchHooks Function()
        > {
  $CoursesTableManager(_$AppDatabase db, Courses table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $CoursesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $CoursesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $CoursesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> course = const Value.absent(),
                Value<int> dayCourse = const Value.absent(),
                Value<double> price = const Value.absent(),
                Value<String?> descreption = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CoursesCompanion(
                course: course,
                dayCourse: dayCourse,
                price: price,
                descreption: descreption,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String course,
                required int dayCourse,
                required double price,
                Value<String?> descreption = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CoursesCompanion.insert(
                course: course,
                dayCourse: dayCourse,
                price: price,
                descreption: descreption,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $CoursesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Courses,
      Course,
      $CoursesFilterComposer,
      $CoursesOrderingComposer,
      $CoursesAnnotationComposer,
      $CoursesCreateCompanionBuilder,
      $CoursesUpdateCompanionBuilder,
      (Course, BaseReferences<_$AppDatabase, Courses, Course>),
      Course,
      PrefetchHooks Function()
    >;
typedef $TeachersCreateCompanionBuilder =
    TeachersCompanion Function({
      Value<int> teacherId,
      Value<String?> username,
      Value<String?> pass,
      required String n1,
      Value<String?> n2,
      Value<String?> n3,
      required String n4,
      required String phoneNumber,
      Value<String?> email,
      Value<String?> c1,
      Value<int?> s1,
      Value<String?> c2,
      Value<int?> s2,
      Value<String?> c3,
      Value<int?> s3,
      Value<String?> c4,
      Value<int?> s4,
      Value<String?> c5,
      Value<int?> s5,
      Value<String?> c6,
      Value<int?> s6,
      Value<String?> c7,
      Value<int?> s7,
      Value<String?> c8,
      Value<int?> s8,
    });
typedef $TeachersUpdateCompanionBuilder =
    TeachersCompanion Function({
      Value<int> teacherId,
      Value<String?> username,
      Value<String?> pass,
      Value<String> n1,
      Value<String?> n2,
      Value<String?> n3,
      Value<String> n4,
      Value<String> phoneNumber,
      Value<String?> email,
      Value<String?> c1,
      Value<int?> s1,
      Value<String?> c2,
      Value<int?> s2,
      Value<String?> c3,
      Value<int?> s3,
      Value<String?> c4,
      Value<int?> s4,
      Value<String?> c5,
      Value<int?> s5,
      Value<String?> c6,
      Value<int?> s6,
      Value<String?> c7,
      Value<int?> s7,
      Value<String?> c8,
      Value<int?> s8,
    });

class $TeachersFilterComposer extends Composer<_$AppDatabase, Teachers> {
  $TeachersFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get teacherId => $composableBuilder(
    column: $table.teacherId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pass => $composableBuilder(
    column: $table.pass,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get n1 => $composableBuilder(
    column: $table.n1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get n2 => $composableBuilder(
    column: $table.n2,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get n3 => $composableBuilder(
    column: $table.n3,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get n4 => $composableBuilder(
    column: $table.n4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get c1 => $composableBuilder(
    column: $table.c1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get s1 => $composableBuilder(
    column: $table.s1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get c2 => $composableBuilder(
    column: $table.c2,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get s2 => $composableBuilder(
    column: $table.s2,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get c3 => $composableBuilder(
    column: $table.c3,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get s3 => $composableBuilder(
    column: $table.s3,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get c4 => $composableBuilder(
    column: $table.c4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get s4 => $composableBuilder(
    column: $table.s4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get c5 => $composableBuilder(
    column: $table.c5,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get s5 => $composableBuilder(
    column: $table.s5,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get c6 => $composableBuilder(
    column: $table.c6,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get s6 => $composableBuilder(
    column: $table.s6,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get c7 => $composableBuilder(
    column: $table.c7,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get s7 => $composableBuilder(
    column: $table.s7,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get c8 => $composableBuilder(
    column: $table.c8,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get s8 => $composableBuilder(
    column: $table.s8,
    builder: (column) => ColumnFilters(column),
  );
}

class $TeachersOrderingComposer extends Composer<_$AppDatabase, Teachers> {
  $TeachersOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get teacherId => $composableBuilder(
    column: $table.teacherId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pass => $composableBuilder(
    column: $table.pass,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get n1 => $composableBuilder(
    column: $table.n1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get n2 => $composableBuilder(
    column: $table.n2,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get n3 => $composableBuilder(
    column: $table.n3,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get n4 => $composableBuilder(
    column: $table.n4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get c1 => $composableBuilder(
    column: $table.c1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get s1 => $composableBuilder(
    column: $table.s1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get c2 => $composableBuilder(
    column: $table.c2,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get s2 => $composableBuilder(
    column: $table.s2,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get c3 => $composableBuilder(
    column: $table.c3,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get s3 => $composableBuilder(
    column: $table.s3,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get c4 => $composableBuilder(
    column: $table.c4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get s4 => $composableBuilder(
    column: $table.s4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get c5 => $composableBuilder(
    column: $table.c5,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get s5 => $composableBuilder(
    column: $table.s5,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get c6 => $composableBuilder(
    column: $table.c6,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get s6 => $composableBuilder(
    column: $table.s6,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get c7 => $composableBuilder(
    column: $table.c7,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get s7 => $composableBuilder(
    column: $table.s7,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get c8 => $composableBuilder(
    column: $table.c8,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get s8 => $composableBuilder(
    column: $table.s8,
    builder: (column) => ColumnOrderings(column),
  );
}

class $TeachersAnnotationComposer extends Composer<_$AppDatabase, Teachers> {
  $TeachersAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get teacherId =>
      $composableBuilder(column: $table.teacherId, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get pass =>
      $composableBuilder(column: $table.pass, builder: (column) => column);

  GeneratedColumn<String> get n1 =>
      $composableBuilder(column: $table.n1, builder: (column) => column);

  GeneratedColumn<String> get n2 =>
      $composableBuilder(column: $table.n2, builder: (column) => column);

  GeneratedColumn<String> get n3 =>
      $composableBuilder(column: $table.n3, builder: (column) => column);

  GeneratedColumn<String> get n4 =>
      $composableBuilder(column: $table.n4, builder: (column) => column);

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get c1 =>
      $composableBuilder(column: $table.c1, builder: (column) => column);

  GeneratedColumn<int> get s1 =>
      $composableBuilder(column: $table.s1, builder: (column) => column);

  GeneratedColumn<String> get c2 =>
      $composableBuilder(column: $table.c2, builder: (column) => column);

  GeneratedColumn<int> get s2 =>
      $composableBuilder(column: $table.s2, builder: (column) => column);

  GeneratedColumn<String> get c3 =>
      $composableBuilder(column: $table.c3, builder: (column) => column);

  GeneratedColumn<int> get s3 =>
      $composableBuilder(column: $table.s3, builder: (column) => column);

  GeneratedColumn<String> get c4 =>
      $composableBuilder(column: $table.c4, builder: (column) => column);

  GeneratedColumn<int> get s4 =>
      $composableBuilder(column: $table.s4, builder: (column) => column);

  GeneratedColumn<String> get c5 =>
      $composableBuilder(column: $table.c5, builder: (column) => column);

  GeneratedColumn<int> get s5 =>
      $composableBuilder(column: $table.s5, builder: (column) => column);

  GeneratedColumn<String> get c6 =>
      $composableBuilder(column: $table.c6, builder: (column) => column);

  GeneratedColumn<int> get s6 =>
      $composableBuilder(column: $table.s6, builder: (column) => column);

  GeneratedColumn<String> get c7 =>
      $composableBuilder(column: $table.c7, builder: (column) => column);

  GeneratedColumn<int> get s7 =>
      $composableBuilder(column: $table.s7, builder: (column) => column);

  GeneratedColumn<String> get c8 =>
      $composableBuilder(column: $table.c8, builder: (column) => column);

  GeneratedColumn<int> get s8 =>
      $composableBuilder(column: $table.s8, builder: (column) => column);
}

class $TeachersTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Teachers,
          Teacher,
          $TeachersFilterComposer,
          $TeachersOrderingComposer,
          $TeachersAnnotationComposer,
          $TeachersCreateCompanionBuilder,
          $TeachersUpdateCompanionBuilder,
          (Teacher, BaseReferences<_$AppDatabase, Teachers, Teacher>),
          Teacher,
          PrefetchHooks Function()
        > {
  $TeachersTableManager(_$AppDatabase db, Teachers table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $TeachersFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $TeachersOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $TeachersAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> teacherId = const Value.absent(),
                Value<String?> username = const Value.absent(),
                Value<String?> pass = const Value.absent(),
                Value<String> n1 = const Value.absent(),
                Value<String?> n2 = const Value.absent(),
                Value<String?> n3 = const Value.absent(),
                Value<String> n4 = const Value.absent(),
                Value<String> phoneNumber = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String?> c1 = const Value.absent(),
                Value<int?> s1 = const Value.absent(),
                Value<String?> c2 = const Value.absent(),
                Value<int?> s2 = const Value.absent(),
                Value<String?> c3 = const Value.absent(),
                Value<int?> s3 = const Value.absent(),
                Value<String?> c4 = const Value.absent(),
                Value<int?> s4 = const Value.absent(),
                Value<String?> c5 = const Value.absent(),
                Value<int?> s5 = const Value.absent(),
                Value<String?> c6 = const Value.absent(),
                Value<int?> s6 = const Value.absent(),
                Value<String?> c7 = const Value.absent(),
                Value<int?> s7 = const Value.absent(),
                Value<String?> c8 = const Value.absent(),
                Value<int?> s8 = const Value.absent(),
              }) => TeachersCompanion(
                teacherId: teacherId,
                username: username,
                pass: pass,
                n1: n1,
                n2: n2,
                n3: n3,
                n4: n4,
                phoneNumber: phoneNumber,
                email: email,
                c1: c1,
                s1: s1,
                c2: c2,
                s2: s2,
                c3: c3,
                s3: s3,
                c4: c4,
                s4: s4,
                c5: c5,
                s5: s5,
                c6: c6,
                s6: s6,
                c7: c7,
                s7: s7,
                c8: c8,
                s8: s8,
              ),
          createCompanionCallback:
              ({
                Value<int> teacherId = const Value.absent(),
                Value<String?> username = const Value.absent(),
                Value<String?> pass = const Value.absent(),
                required String n1,
                Value<String?> n2 = const Value.absent(),
                Value<String?> n3 = const Value.absent(),
                required String n4,
                required String phoneNumber,
                Value<String?> email = const Value.absent(),
                Value<String?> c1 = const Value.absent(),
                Value<int?> s1 = const Value.absent(),
                Value<String?> c2 = const Value.absent(),
                Value<int?> s2 = const Value.absent(),
                Value<String?> c3 = const Value.absent(),
                Value<int?> s3 = const Value.absent(),
                Value<String?> c4 = const Value.absent(),
                Value<int?> s4 = const Value.absent(),
                Value<String?> c5 = const Value.absent(),
                Value<int?> s5 = const Value.absent(),
                Value<String?> c6 = const Value.absent(),
                Value<int?> s6 = const Value.absent(),
                Value<String?> c7 = const Value.absent(),
                Value<int?> s7 = const Value.absent(),
                Value<String?> c8 = const Value.absent(),
                Value<int?> s8 = const Value.absent(),
              }) => TeachersCompanion.insert(
                teacherId: teacherId,
                username: username,
                pass: pass,
                n1: n1,
                n2: n2,
                n3: n3,
                n4: n4,
                phoneNumber: phoneNumber,
                email: email,
                c1: c1,
                s1: s1,
                c2: c2,
                s2: s2,
                c3: c3,
                s3: s3,
                c4: c4,
                s4: s4,
                c5: c5,
                s5: s5,
                c6: c6,
                s6: s6,
                c7: c7,
                s7: s7,
                c8: c8,
                s8: s8,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $TeachersProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Teachers,
      Teacher,
      $TeachersFilterComposer,
      $TeachersOrderingComposer,
      $TeachersAnnotationComposer,
      $TeachersCreateCompanionBuilder,
      $TeachersUpdateCompanionBuilder,
      (Teacher, BaseReferences<_$AppDatabase, Teachers, Teacher>),
      Teacher,
      PrefetchHooks Function()
    >;
typedef $ClassesCreateCompanionBuilder =
    ClassesCompanion Function({
      required String course,
      required int section,
      required int teacherId,
      Value<String?> roomClass,
      required DateTime startCourse,
      Value<double?> revenue,
      Value<int?> countStudent,
      Value<int> rowid,
    });
typedef $ClassesUpdateCompanionBuilder =
    ClassesCompanion Function({
      Value<String> course,
      Value<int> section,
      Value<int> teacherId,
      Value<String?> roomClass,
      Value<DateTime> startCourse,
      Value<double?> revenue,
      Value<int?> countStudent,
      Value<int> rowid,
    });

class $ClassesFilterComposer extends Composer<_$AppDatabase, Classes> {
  $ClassesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get course => $composableBuilder(
    column: $table.course,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get section => $composableBuilder(
    column: $table.section,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get teacherId => $composableBuilder(
    column: $table.teacherId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get roomClass => $composableBuilder(
    column: $table.roomClass,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startCourse => $composableBuilder(
    column: $table.startCourse,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get revenue => $composableBuilder(
    column: $table.revenue,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get countStudent => $composableBuilder(
    column: $table.countStudent,
    builder: (column) => ColumnFilters(column),
  );
}

class $ClassesOrderingComposer extends Composer<_$AppDatabase, Classes> {
  $ClassesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get course => $composableBuilder(
    column: $table.course,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get section => $composableBuilder(
    column: $table.section,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get teacherId => $composableBuilder(
    column: $table.teacherId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get roomClass => $composableBuilder(
    column: $table.roomClass,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startCourse => $composableBuilder(
    column: $table.startCourse,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get revenue => $composableBuilder(
    column: $table.revenue,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get countStudent => $composableBuilder(
    column: $table.countStudent,
    builder: (column) => ColumnOrderings(column),
  );
}

class $ClassesAnnotationComposer extends Composer<_$AppDatabase, Classes> {
  $ClassesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get course =>
      $composableBuilder(column: $table.course, builder: (column) => column);

  GeneratedColumn<int> get section =>
      $composableBuilder(column: $table.section, builder: (column) => column);

  GeneratedColumn<int> get teacherId =>
      $composableBuilder(column: $table.teacherId, builder: (column) => column);

  GeneratedColumn<String> get roomClass =>
      $composableBuilder(column: $table.roomClass, builder: (column) => column);

  GeneratedColumn<DateTime> get startCourse => $composableBuilder(
    column: $table.startCourse,
    builder: (column) => column,
  );

  GeneratedColumn<double> get revenue =>
      $composableBuilder(column: $table.revenue, builder: (column) => column);

  GeneratedColumn<int> get countStudent => $composableBuilder(
    column: $table.countStudent,
    builder: (column) => column,
  );
}

class $ClassesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Classes,
          ClassesData,
          $ClassesFilterComposer,
          $ClassesOrderingComposer,
          $ClassesAnnotationComposer,
          $ClassesCreateCompanionBuilder,
          $ClassesUpdateCompanionBuilder,
          (ClassesData, BaseReferences<_$AppDatabase, Classes, ClassesData>),
          ClassesData,
          PrefetchHooks Function()
        > {
  $ClassesTableManager(_$AppDatabase db, Classes table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ClassesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ClassesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ClassesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> course = const Value.absent(),
                Value<int> section = const Value.absent(),
                Value<int> teacherId = const Value.absent(),
                Value<String?> roomClass = const Value.absent(),
                Value<DateTime> startCourse = const Value.absent(),
                Value<double?> revenue = const Value.absent(),
                Value<int?> countStudent = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClassesCompanion(
                course: course,
                section: section,
                teacherId: teacherId,
                roomClass: roomClass,
                startCourse: startCourse,
                revenue: revenue,
                countStudent: countStudent,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String course,
                required int section,
                required int teacherId,
                Value<String?> roomClass = const Value.absent(),
                required DateTime startCourse,
                Value<double?> revenue = const Value.absent(),
                Value<int?> countStudent = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ClassesCompanion.insert(
                course: course,
                section: section,
                teacherId: teacherId,
                roomClass: roomClass,
                startCourse: startCourse,
                revenue: revenue,
                countStudent: countStudent,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ClassesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Classes,
      ClassesData,
      $ClassesFilterComposer,
      $ClassesOrderingComposer,
      $ClassesAnnotationComposer,
      $ClassesCreateCompanionBuilder,
      $ClassesUpdateCompanionBuilder,
      (ClassesData, BaseReferences<_$AppDatabase, Classes, ClassesData>),
      ClassesData,
      PrefetchHooks Function()
    >;
typedef $StudentCreateCompanionBuilder =
    StudentCompanion Function({
      Value<String?> id,
      Value<String?> username,
      Value<String?> pass,
      required String n1,
      required String n2,
      Value<String?> n3,
      Value<String?> n4,
      Value<DateTime?> birthDate,
      required String gender,
      required String phoneNumber,
      Value<String?> email,
      required String course,
      Value<String?> paymentStatus,
      Value<double?> cost,
      required int teacherId,
      Value<int> rowid,
    });
typedef $StudentUpdateCompanionBuilder =
    StudentCompanion Function({
      Value<String?> id,
      Value<String?> username,
      Value<String?> pass,
      Value<String> n1,
      Value<String> n2,
      Value<String?> n3,
      Value<String?> n4,
      Value<DateTime?> birthDate,
      Value<String> gender,
      Value<String> phoneNumber,
      Value<String?> email,
      Value<String> course,
      Value<String?> paymentStatus,
      Value<double?> cost,
      Value<int> teacherId,
      Value<int> rowid,
    });

class $StudentFilterComposer extends Composer<_$AppDatabase, Student> {
  $StudentFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pass => $composableBuilder(
    column: $table.pass,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get n1 => $composableBuilder(
    column: $table.n1,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get n2 => $composableBuilder(
    column: $table.n2,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get n3 => $composableBuilder(
    column: $table.n3,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get n4 => $composableBuilder(
    column: $table.n4,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get course => $composableBuilder(
    column: $table.course,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get paymentStatus => $composableBuilder(
    column: $table.paymentStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get teacherId => $composableBuilder(
    column: $table.teacherId,
    builder: (column) => ColumnFilters(column),
  );
}

class $StudentOrderingComposer extends Composer<_$AppDatabase, Student> {
  $StudentOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get username => $composableBuilder(
    column: $table.username,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pass => $composableBuilder(
    column: $table.pass,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get n1 => $composableBuilder(
    column: $table.n1,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get n2 => $composableBuilder(
    column: $table.n2,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get n3 => $composableBuilder(
    column: $table.n3,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get n4 => $composableBuilder(
    column: $table.n4,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get birthDate => $composableBuilder(
    column: $table.birthDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get gender => $composableBuilder(
    column: $table.gender,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get course => $composableBuilder(
    column: $table.course,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get paymentStatus => $composableBuilder(
    column: $table.paymentStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cost => $composableBuilder(
    column: $table.cost,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get teacherId => $composableBuilder(
    column: $table.teacherId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $StudentAnnotationComposer extends Composer<_$AppDatabase, Student> {
  $StudentAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get username =>
      $composableBuilder(column: $table.username, builder: (column) => column);

  GeneratedColumn<String> get pass =>
      $composableBuilder(column: $table.pass, builder: (column) => column);

  GeneratedColumn<String> get n1 =>
      $composableBuilder(column: $table.n1, builder: (column) => column);

  GeneratedColumn<String> get n2 =>
      $composableBuilder(column: $table.n2, builder: (column) => column);

  GeneratedColumn<String> get n3 =>
      $composableBuilder(column: $table.n3, builder: (column) => column);

  GeneratedColumn<String> get n4 =>
      $composableBuilder(column: $table.n4, builder: (column) => column);

  GeneratedColumn<DateTime> get birthDate =>
      $composableBuilder(column: $table.birthDate, builder: (column) => column);

  GeneratedColumn<String> get gender =>
      $composableBuilder(column: $table.gender, builder: (column) => column);

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get course =>
      $composableBuilder(column: $table.course, builder: (column) => column);

  GeneratedColumn<String> get paymentStatus => $composableBuilder(
    column: $table.paymentStatus,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cost =>
      $composableBuilder(column: $table.cost, builder: (column) => column);

  GeneratedColumn<int> get teacherId =>
      $composableBuilder(column: $table.teacherId, builder: (column) => column);
}

class $StudentTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Student,
          StudentData,
          $StudentFilterComposer,
          $StudentOrderingComposer,
          $StudentAnnotationComposer,
          $StudentCreateCompanionBuilder,
          $StudentUpdateCompanionBuilder,
          (StudentData, BaseReferences<_$AppDatabase, Student, StudentData>),
          StudentData,
          PrefetchHooks Function()
        > {
  $StudentTableManager(_$AppDatabase db, Student table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $StudentFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $StudentOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $StudentAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String?> username = const Value.absent(),
                Value<String?> pass = const Value.absent(),
                Value<String> n1 = const Value.absent(),
                Value<String> n2 = const Value.absent(),
                Value<String?> n3 = const Value.absent(),
                Value<String?> n4 = const Value.absent(),
                Value<DateTime?> birthDate = const Value.absent(),
                Value<String> gender = const Value.absent(),
                Value<String> phoneNumber = const Value.absent(),
                Value<String?> email = const Value.absent(),
                Value<String> course = const Value.absent(),
                Value<String?> paymentStatus = const Value.absent(),
                Value<double?> cost = const Value.absent(),
                Value<int> teacherId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StudentCompanion(
                id: id,
                username: username,
                pass: pass,
                n1: n1,
                n2: n2,
                n3: n3,
                n4: n4,
                birthDate: birthDate,
                gender: gender,
                phoneNumber: phoneNumber,
                email: email,
                course: course,
                paymentStatus: paymentStatus,
                cost: cost,
                teacherId: teacherId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String?> username = const Value.absent(),
                Value<String?> pass = const Value.absent(),
                required String n1,
                required String n2,
                Value<String?> n3 = const Value.absent(),
                Value<String?> n4 = const Value.absent(),
                Value<DateTime?> birthDate = const Value.absent(),
                required String gender,
                required String phoneNumber,
                Value<String?> email = const Value.absent(),
                required String course,
                Value<String?> paymentStatus = const Value.absent(),
                Value<double?> cost = const Value.absent(),
                required int teacherId,
                Value<int> rowid = const Value.absent(),
              }) => StudentCompanion.insert(
                id: id,
                username: username,
                pass: pass,
                n1: n1,
                n2: n2,
                n3: n3,
                n4: n4,
                birthDate: birthDate,
                gender: gender,
                phoneNumber: phoneNumber,
                email: email,
                course: course,
                paymentStatus: paymentStatus,
                cost: cost,
                teacherId: teacherId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $StudentProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Student,
      StudentData,
      $StudentFilterComposer,
      $StudentOrderingComposer,
      $StudentAnnotationComposer,
      $StudentCreateCompanionBuilder,
      $StudentUpdateCompanionBuilder,
      (StudentData, BaseReferences<_$AppDatabase, Student, StudentData>),
      StudentData,
      PrefetchHooks Function()
    >;
typedef $DebtsCreateCompanionBuilder =
    DebtsCompanion Function({
      required String idStudent,
      required String course,
      Value<double?> totalAmount,
      Value<double?> amountPaid,
      Value<double?> balance,
      Value<String?> descreption,
      Value<int> rowid,
    });
typedef $DebtsUpdateCompanionBuilder =
    DebtsCompanion Function({
      Value<String> idStudent,
      Value<String> course,
      Value<double?> totalAmount,
      Value<double?> amountPaid,
      Value<double?> balance,
      Value<String?> descreption,
      Value<int> rowid,
    });

class $DebtsFilterComposer extends Composer<_$AppDatabase, Debts> {
  $DebtsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get idStudent => $composableBuilder(
    column: $table.idStudent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get course => $composableBuilder(
    column: $table.course,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get amountPaid => $composableBuilder(
    column: $table.amountPaid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get descreption => $composableBuilder(
    column: $table.descreption,
    builder: (column) => ColumnFilters(column),
  );
}

class $DebtsOrderingComposer extends Composer<_$AppDatabase, Debts> {
  $DebtsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get idStudent => $composableBuilder(
    column: $table.idStudent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get course => $composableBuilder(
    column: $table.course,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get amountPaid => $composableBuilder(
    column: $table.amountPaid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get balance => $composableBuilder(
    column: $table.balance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descreption => $composableBuilder(
    column: $table.descreption,
    builder: (column) => ColumnOrderings(column),
  );
}

class $DebtsAnnotationComposer extends Composer<_$AppDatabase, Debts> {
  $DebtsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get idStudent =>
      $composableBuilder(column: $table.idStudent, builder: (column) => column);

  GeneratedColumn<String> get course =>
      $composableBuilder(column: $table.course, builder: (column) => column);

  GeneratedColumn<double> get totalAmount => $composableBuilder(
    column: $table.totalAmount,
    builder: (column) => column,
  );

  GeneratedColumn<double> get amountPaid => $composableBuilder(
    column: $table.amountPaid,
    builder: (column) => column,
  );

  GeneratedColumn<double> get balance =>
      $composableBuilder(column: $table.balance, builder: (column) => column);

  GeneratedColumn<String> get descreption => $composableBuilder(
    column: $table.descreption,
    builder: (column) => column,
  );
}

class $DebtsTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Debts,
          Debt,
          $DebtsFilterComposer,
          $DebtsOrderingComposer,
          $DebtsAnnotationComposer,
          $DebtsCreateCompanionBuilder,
          $DebtsUpdateCompanionBuilder,
          (Debt, BaseReferences<_$AppDatabase, Debts, Debt>),
          Debt,
          PrefetchHooks Function()
        > {
  $DebtsTableManager(_$AppDatabase db, Debts table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $DebtsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $DebtsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $DebtsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> idStudent = const Value.absent(),
                Value<String> course = const Value.absent(),
                Value<double?> totalAmount = const Value.absent(),
                Value<double?> amountPaid = const Value.absent(),
                Value<double?> balance = const Value.absent(),
                Value<String?> descreption = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DebtsCompanion(
                idStudent: idStudent,
                course: course,
                totalAmount: totalAmount,
                amountPaid: amountPaid,
                balance: balance,
                descreption: descreption,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String idStudent,
                required String course,
                Value<double?> totalAmount = const Value.absent(),
                Value<double?> amountPaid = const Value.absent(),
                Value<double?> balance = const Value.absent(),
                Value<String?> descreption = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DebtsCompanion.insert(
                idStudent: idStudent,
                course: course,
                totalAmount: totalAmount,
                amountPaid: amountPaid,
                balance: balance,
                descreption: descreption,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $DebtsProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Debts,
      Debt,
      $DebtsFilterComposer,
      $DebtsOrderingComposer,
      $DebtsAnnotationComposer,
      $DebtsCreateCompanionBuilder,
      $DebtsUpdateCompanionBuilder,
      (Debt, BaseReferences<_$AppDatabase, Debts, Debt>),
      Debt,
      PrefetchHooks Function()
    >;
typedef $RevenueCreateCompanionBuilder =
    RevenueCompanion Function({
      Value<int> serialNumber,
      required String studentID,
      required DateTime transactionDate,
      required String phoneNumber,
      required String coursepk,
      Value<double?> bankTransfer,
      Value<double?> cash,
      Value<double?> posCard,
      Value<String?> notes,
    });
typedef $RevenueUpdateCompanionBuilder =
    RevenueCompanion Function({
      Value<int> serialNumber,
      Value<String> studentID,
      Value<DateTime> transactionDate,
      Value<String> phoneNumber,
      Value<String> coursepk,
      Value<double?> bankTransfer,
      Value<double?> cash,
      Value<double?> posCard,
      Value<String?> notes,
    });

class $RevenueFilterComposer extends Composer<_$AppDatabase, Revenue> {
  $RevenueFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get serialNumber => $composableBuilder(
    column: $table.serialNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get studentID => $composableBuilder(
    column: $table.studentID,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get coursepk => $composableBuilder(
    column: $table.coursepk,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get bankTransfer => $composableBuilder(
    column: $table.bankTransfer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get cash => $composableBuilder(
    column: $table.cash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get posCard => $composableBuilder(
    column: $table.posCard,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnFilters(column),
  );
}

class $RevenueOrderingComposer extends Composer<_$AppDatabase, Revenue> {
  $RevenueOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get serialNumber => $composableBuilder(
    column: $table.serialNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get studentID => $composableBuilder(
    column: $table.studentID,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get coursepk => $composableBuilder(
    column: $table.coursepk,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get bankTransfer => $composableBuilder(
    column: $table.bankTransfer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get cash => $composableBuilder(
    column: $table.cash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get posCard => $composableBuilder(
    column: $table.posCard,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get notes => $composableBuilder(
    column: $table.notes,
    builder: (column) => ColumnOrderings(column),
  );
}

class $RevenueAnnotationComposer extends Composer<_$AppDatabase, Revenue> {
  $RevenueAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get serialNumber => $composableBuilder(
    column: $table.serialNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get studentID =>
      $composableBuilder(column: $table.studentID, builder: (column) => column);

  GeneratedColumn<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => column,
  );

  GeneratedColumn<String> get phoneNumber => $composableBuilder(
    column: $table.phoneNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get coursepk =>
      $composableBuilder(column: $table.coursepk, builder: (column) => column);

  GeneratedColumn<double> get bankTransfer => $composableBuilder(
    column: $table.bankTransfer,
    builder: (column) => column,
  );

  GeneratedColumn<double> get cash =>
      $composableBuilder(column: $table.cash, builder: (column) => column);

  GeneratedColumn<double> get posCard =>
      $composableBuilder(column: $table.posCard, builder: (column) => column);

  GeneratedColumn<String> get notes =>
      $composableBuilder(column: $table.notes, builder: (column) => column);
}

class $RevenueTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Revenue,
          RevenueData,
          $RevenueFilterComposer,
          $RevenueOrderingComposer,
          $RevenueAnnotationComposer,
          $RevenueCreateCompanionBuilder,
          $RevenueUpdateCompanionBuilder,
          (RevenueData, BaseReferences<_$AppDatabase, Revenue, RevenueData>),
          RevenueData,
          PrefetchHooks Function()
        > {
  $RevenueTableManager(_$AppDatabase db, Revenue table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $RevenueFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $RevenueOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $RevenueAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> serialNumber = const Value.absent(),
                Value<String> studentID = const Value.absent(),
                Value<DateTime> transactionDate = const Value.absent(),
                Value<String> phoneNumber = const Value.absent(),
                Value<String> coursepk = const Value.absent(),
                Value<double?> bankTransfer = const Value.absent(),
                Value<double?> cash = const Value.absent(),
                Value<double?> posCard = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => RevenueCompanion(
                serialNumber: serialNumber,
                studentID: studentID,
                transactionDate: transactionDate,
                phoneNumber: phoneNumber,
                coursepk: coursepk,
                bankTransfer: bankTransfer,
                cash: cash,
                posCard: posCard,
                notes: notes,
              ),
          createCompanionCallback:
              ({
                Value<int> serialNumber = const Value.absent(),
                required String studentID,
                required DateTime transactionDate,
                required String phoneNumber,
                required String coursepk,
                Value<double?> bankTransfer = const Value.absent(),
                Value<double?> cash = const Value.absent(),
                Value<double?> posCard = const Value.absent(),
                Value<String?> notes = const Value.absent(),
              }) => RevenueCompanion.insert(
                serialNumber: serialNumber,
                studentID: studentID,
                transactionDate: transactionDate,
                phoneNumber: phoneNumber,
                coursepk: coursepk,
                bankTransfer: bankTransfer,
                cash: cash,
                posCard: posCard,
                notes: notes,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $RevenueProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Revenue,
      RevenueData,
      $RevenueFilterComposer,
      $RevenueOrderingComposer,
      $RevenueAnnotationComposer,
      $RevenueCreateCompanionBuilder,
      $RevenueUpdateCompanionBuilder,
      (RevenueData, BaseReferences<_$AppDatabase, Revenue, RevenueData>),
      RevenueData,
      PrefetchHooks Function()
    >;
typedef $ExpensesCreateCompanionBuilder =
    ExpensesCompanion Function({
      Value<int> serialNumber,
      Value<String?> description,
      Value<double?> expenseTransfer,
      Value<double?> expenseCash,
      Value<double?> expenseCard,
      Value<String?> expenseNotes,
      Value<DateTime?> transactionDate,
    });
typedef $ExpensesUpdateCompanionBuilder =
    ExpensesCompanion Function({
      Value<int> serialNumber,
      Value<String?> description,
      Value<double?> expenseTransfer,
      Value<double?> expenseCash,
      Value<double?> expenseCard,
      Value<String?> expenseNotes,
      Value<DateTime?> transactionDate,
    });

class $ExpensesFilterComposer extends Composer<_$AppDatabase, Expenses> {
  $ExpensesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get serialNumber => $composableBuilder(
    column: $table.serialNumber,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get expenseTransfer => $composableBuilder(
    column: $table.expenseTransfer,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get expenseCash => $composableBuilder(
    column: $table.expenseCash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get expenseCard => $composableBuilder(
    column: $table.expenseCard,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get expenseNotes => $composableBuilder(
    column: $table.expenseNotes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnFilters(column),
  );
}

class $ExpensesOrderingComposer extends Composer<_$AppDatabase, Expenses> {
  $ExpensesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get serialNumber => $composableBuilder(
    column: $table.serialNumber,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get expenseTransfer => $composableBuilder(
    column: $table.expenseTransfer,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get expenseCash => $composableBuilder(
    column: $table.expenseCash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get expenseCard => $composableBuilder(
    column: $table.expenseCard,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get expenseNotes => $composableBuilder(
    column: $table.expenseNotes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => ColumnOrderings(column),
  );
}

class $ExpensesAnnotationComposer extends Composer<_$AppDatabase, Expenses> {
  $ExpensesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get serialNumber => $composableBuilder(
    column: $table.serialNumber,
    builder: (column) => column,
  );

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumn<double> get expenseTransfer => $composableBuilder(
    column: $table.expenseTransfer,
    builder: (column) => column,
  );

  GeneratedColumn<double> get expenseCash => $composableBuilder(
    column: $table.expenseCash,
    builder: (column) => column,
  );

  GeneratedColumn<double> get expenseCard => $composableBuilder(
    column: $table.expenseCard,
    builder: (column) => column,
  );

  GeneratedColumn<String> get expenseNotes => $composableBuilder(
    column: $table.expenseNotes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get transactionDate => $composableBuilder(
    column: $table.transactionDate,
    builder: (column) => column,
  );
}

class $ExpensesTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          Expenses,
          Expense,
          $ExpensesFilterComposer,
          $ExpensesOrderingComposer,
          $ExpensesAnnotationComposer,
          $ExpensesCreateCompanionBuilder,
          $ExpensesUpdateCompanionBuilder,
          (Expense, BaseReferences<_$AppDatabase, Expenses, Expense>),
          Expense,
          PrefetchHooks Function()
        > {
  $ExpensesTableManager(_$AppDatabase db, Expenses table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ExpensesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ExpensesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ExpensesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> serialNumber = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<double?> expenseTransfer = const Value.absent(),
                Value<double?> expenseCash = const Value.absent(),
                Value<double?> expenseCard = const Value.absent(),
                Value<String?> expenseNotes = const Value.absent(),
                Value<DateTime?> transactionDate = const Value.absent(),
              }) => ExpensesCompanion(
                serialNumber: serialNumber,
                description: description,
                expenseTransfer: expenseTransfer,
                expenseCash: expenseCash,
                expenseCard: expenseCard,
                expenseNotes: expenseNotes,
                transactionDate: transactionDate,
              ),
          createCompanionCallback:
              ({
                Value<int> serialNumber = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<double?> expenseTransfer = const Value.absent(),
                Value<double?> expenseCash = const Value.absent(),
                Value<double?> expenseCard = const Value.absent(),
                Value<String?> expenseNotes = const Value.absent(),
                Value<DateTime?> transactionDate = const Value.absent(),
              }) => ExpensesCompanion.insert(
                serialNumber: serialNumber,
                description: description,
                expenseTransfer: expenseTransfer,
                expenseCash: expenseCash,
                expenseCard: expenseCard,
                expenseNotes: expenseNotes,
                transactionDate: transactionDate,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $ExpensesProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      Expenses,
      Expense,
      $ExpensesFilterComposer,
      $ExpensesOrderingComposer,
      $ExpensesAnnotationComposer,
      $ExpensesCreateCompanionBuilder,
      $ExpensesUpdateCompanionBuilder,
      (Expense, BaseReferences<_$AppDatabase, Expenses, Expense>),
      Expense,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $CoursesTableManager get courses => $CoursesTableManager(_db, _db.courses);
  $TeachersTableManager get teachers =>
      $TeachersTableManager(_db, _db.teachers);
  $ClassesTableManager get classes => $ClassesTableManager(_db, _db.classes);
  $StudentTableManager get student => $StudentTableManager(_db, _db.student);
  $DebtsTableManager get debts => $DebtsTableManager(_db, _db.debts);
  $RevenueTableManager get revenue => $RevenueTableManager(_db, _db.revenue);
  $ExpensesTableManager get expenses =>
      $ExpensesTableManager(_db, _db.expenses);
}
