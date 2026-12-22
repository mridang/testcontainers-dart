/// Fixture library for the v23 round.
library;


/// Callback alias that is used by a method.
typedef W23Callback = void Function(int a);

/// Class whose parameter annotation moves to an alias.
class W23UsesAlias {
  /// Takes a function.
  void run(void Function(int a) f) {}
}


/// Extension that gains a method.
extension W23Ext on String {
  /// Stays.
  int get stays => 1;
}


/// Enhanced enum that gains a method.
enum W23Mode {
  /// Fast.
  fast,

  /// Slow.
  slow,
}


/// Class whose constructor gains an optional named parameter.
class W23Ctor {
  /// Builds it.
  W23Ctor(int a);
}


/// Class that gains a factory constructor.
class W23Factory {
  /// Builds it.
  W23Factory();
}


/// Class whose constructor becomes const.
class W23ConstCtor {
  /// The value.
  final int v;

  /// Builds it.
  W23ConstCtor(this.v);
}


/// Final class that becomes a plain class.
final class W23WasFinal {
  /// Stays.
  void stays() {}
}


/// Class whose type parameter bound is loosened.
class W23Bound<T extends num> {
  /// The value.
  T? v;
}


/// Parent that gains a method.
class W23MoveUpParent {}

/// Child that loses a method to its parent.
class W23MoveUpChild extends W23MoveUpParent {
  /// Moved up.
  int moved() => 1;
}


/// Abstract class that gains a concrete method.
abstract class W23AbsGains {
  /// Stays.
  int stays();
}


/// Class whose private member is renamed.
class W23Private {
  int _concealed = 1;

  /// Stays.
  int stays() => _concealed;
}


/// Function that stays.
int w23HiddenUser() => 1;


/// Class whose members are reordered.
class W23Order {
  /// Third.
  static const int third = 3;

  /// Second.
  int second() => 2;

  /// First.
  int first() => 1;
}


/// Class that gains a static constant.
class W23GainsConst {
  /// Gained.
  static const int limit = 5;

  /// Stays.
  int stays() => 1;
}


/// Class with a documentation-only change, described at more length.
class W23DocOnly {
  /// New description.
  ///
  /// It now has a second paragraph.
  void run() {}
}


int _w23HelperNew() => 1;

/// Function that stays.
int w23HelperUser() => _w23HelperNew();


/// Base class that becomes a plain class.
class W23WasBase {
  /// Stays.
  void stays() {}
}


/// Class whose method parameter is widened to a supertype.
class W23WidenParam {
  /// Runs.
  int run(Iterable<int> a) => a.length;
}


/// Class that gains an operator.
class W23GainsOperator {
  /// The value.
  final int v = 1;

  /// Gained.
  int operator +(int other) => v + other;
}


/// Class whose type parameter bound is tightened.
class W23Tight<T> {
  /// The value.
  T? v;
}


/// Class that gains a type parameter.
class W23GainsParam {
  /// Stays.
  void stays() {}
}


/// Parent that loses a method to its child.
class W23MoveDownParent {
  /// Moved down.
  int moved() => 1;
}

/// Child that gains the method.
class W23MoveDownChild extends W23MoveDownParent {}


/// Interface that a class stops implementing.
abstract class W23Iface {
  /// Required.
  int required();
}

/// Class that stops implementing an interface.
class W23StopsImplements implements W23Iface {
  @override
  int required() => 1;
}


/// Mixin that a class stops using.
mixin W23UsedMixin {
  /// Mixed in.
  int mixed() => 1;
}

/// Class that stops using a mixin.
class W23StopsMixin with W23UsedMixin {
  /// Stays.
  void stays() {}
}


/// Class that becomes final.
class W23BecomesFinal {
  /// Stays.
  void stays() {}
}


/// Class that becomes abstract.
class W23BecomesAbstract {
  /// Stays.
  void stays() {}
}


/// Class whose constructor stops being const.
class W23LosesConst {
  /// The value.
  final int v;

  /// Builds it.
  const W23LosesConst(this.v);
}


/// Class that loses a factory constructor.
class W23LosesFactory {
  /// Builds it.
  W23LosesFactory();

  /// Goes.
  factory W23LosesFactory.shared() => W23LosesFactory();
}


/// Class whose named constructor is renamed.
class W23RenamedCtor {
  /// Builds it from a value.
  W23RenamedCtor.fromValue(int v);
}


/// Class whose field becomes final.
class W23FieldFinal {
  /// The value.
  int v = 0;
}


/// Callback alias whose parameter type changes.
typedef W23ChangedAlias = void Function(int a);


/// Class whose method return becomes nullable.
class W23NullableReturn {
  /// Finds it.
  int find() => 1;
}


/// Class whose positional parameter becomes a required named one.
class W23PosToNamed {
  /// Runs.
  int run(int a) => a;
}


/// Class whose static method becomes an instance method.
class W23StaticToInstance {
  /// Makes one.
  static int make() => 1;
}


/// Extension type that is new.
extension type W23NewExtType(int v) {
  /// Doubles it.
  int get doubled => v * 2;
}


/// Constant that is new.
const int w23NewConstant = 1;


/// Function that is new.
int w23NewFunction() => 1;

/// Class that is new.
class W23NewClass {
  /// Value.
  int get value => 1;
}
