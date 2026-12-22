/// Marker interface.
class V21NbIface {}

/// Class that gains an implements clause.
class V21NbImpl implements V21NbIface {}

/// Enum that gains a member.
enum V21NbEnum {
  /// First.
  a,

  /// Second.
  b;

  /// Label.
  String get label => name;
}

/// Function type whose parameter is renamed.
typedef V21NbFn = void Function(int b);

/// Class whose documentation changed and now says a good deal more.
class V21NbDoc {}

/// Class whose members are reordered.
class V21NbOrder {
  /// Second method.
  void b() {}

  /// First method.
  void a() {}
}

/// Class with a method that gets deprecated.
class V21NbDeprecate {
  /// Method to deprecate.
  @Deprecated('Use something else.')
  void old() {}
}

/// Abstract class whose method gets a body.
abstract class V21NbAbsM {
  /// Method.
  void m() {}
}

/// Extension that gains a getter.
extension V21NbExt on int {
  /// First getter.
  int get first => this;

  /// Second getter.
  int get second => this;
}

/// Class with a private field whose type changes.
class V21NbPrivate {
  String _p = '';

  /// Reads it.
  int read() => _p.length;
}

/// Class that gains a static constant.
class V21NbStaticConst {
  /// Existing.
  int x = 0;

  /// New constant.
  static const int added = 3;
}

/// Constant whose value changes.
const int v21NbConst = 2;

/// Function that gains another optional parameter.
void v21NbOptPos(int a, [int b = 0, int c = 0]) {}

/// Class that gains a named constructor.
class V21NbNamedCtor {
  /// Default constructor.
  V21NbNamedCtor();

  /// New named constructor.
  V21NbNamedCtor.other();
}

/// Class that overrides toString.
class V21NbToStr {
  @override
  String toString() => 'x';
}

/// Class whose type parameter bound is loosened.
class V21NbBoundLoose<T extends num> {}

/// Function whose parameter widens.
void v21NbA(num a) {}

/// Class whose constructor gains an optional named parameter.
class V21NbCtor {
  /// Constructor.
  V21NbCtor(int a, {int b = 0});
}

/// Class that gains a static method.
class V21NbStatic {
  /// Existing.
  void keep() {}

  /// New static method.
  static void added() {}
}

/// Class whose type parameter is renamed.
class V21NbTP<E> {
  /// Value.
  E? v;
}

/// Function whose return type narrows.
List<int> v21NbRet() => [];

/// Function whose parameter becomes nullable.
void v21NbNullable(int? a) {}

/// Function whose required named parameter gets a default.
void v21NbReqNamed({int a = 0}) {}

/// Class whose field becomes a getter and setter pair.
class V21NbAccessors {
  int _f = 0;

  /// Getter.
  int get fieldToAcc => _f;

  /// Setter.
  set fieldToAcc(int v) {
    _f = v;
  }
}

/// New function.
void v21NewFn() {}

/// New class.
class V21NewClass {}

/// New mixin.
mixin V21NewMixin {}

/// New typedef.
typedef V21NewTypedef = int Function();

/// New extension type.
extension type V21NewExtT(int v) {}

/// New enum.
enum V21NewEnum {
  /// Only.
  only
}

/// New extension.
extension V21NewExt on String {}

/// Function return widened in a new type.
void v21Placeholder() {}

/// Function whose parameter narrows.
void v21BParamNarrow(num a) {}

/// Function whose return type becomes nullable.
int v21BRetWiden() => 1;

/// Class whose field type changes.
class V21BField {
  /// Field.
  int f = 0;
}

/// Class that becomes abstract.
class V21BAbs {}

/// Class whose constructor gains a required parameter.
class V21BReqCtor {
  /// Constructor.
  V21BReqCtor();
}

/// Function that loses an optional positional parameter.
void v21BDropPos(int a, [int b = 0]) {}

/// Class whose method becomes static.
class V21BStatic {
  /// Method.
  void instToStatic() {}
}

/// Enum that loses a value.
enum V21BEnum {
  /// A.
  a,

  /// B.
  b,

  /// C.
  c
}

/// First base.
class V21BBaseOne {}

/// Second base.
class V21BBaseTwo {}

/// Class whose superclass changes.
class V21BSuper extends V21BBaseOne {}

/// Interface with a method.
abstract class V21BIface {
  /// Method.
  void im();
}

/// Class that stops implementing an interface.
class V21BImpl implements V21BIface {
  @override
  void im() {}
}

/// Class that loses a getter.
class V21BGetter {
  /// Getter that goes.
  int get gone => 1;

  /// Stays.
  int get stays => 1;
}

/// Function type whose parameter type changes.
typedef V21BTypedef = int Function(int a);

/// Class that gains a type parameter.
class V21BGen<T> {}

/// Class whose bound is tightened.
class V21BBound<T extends num> {}

/// Class whose field becomes final.
class V21BFinal {
  /// Field.
  int f = 0;
}

/// Function that loses a named parameter.
void v21BNamedDrop({int a = 0, int b = 0}) {}

/// Function whose named parameter is renamed.
void v21BNamedRen({int a = 0}) {}

/// Class whose constructor becomes private.
class V21BPrivCtor {
  /// Constructor.
  V21BPrivCtor();
}

/// Constant that stops being const.
const int v21BConst = 1;

/// Function that stops being async.
Future<int> v21BFut() async => 1;

/// Extension type whose representation changes.
extension type V21BExtT(int v) {}

/// Function whose nullable parameter becomes non-null.
void v21BNullParam(int? a) {}

/// Function whose return type becomes void.
int v21BToVoid() => 1;

/// Function whose positional parameter becomes named.
void v21BPosToNamed(int a, int b) {}
