/// Constant that stays.
const int stays = 1;

/// New constant.
const int fresh = 5;

/// New function.
void freshFn() {}

/// New class.
class FreshClass {}

/// New mixin.
mixin FreshMixin {}

/// New enum.
enum FreshEnum {
  /// Value.
  v
}

/// New extension.
extension FreshExt on int {}

/// New typedef.
typedef FreshTypedef = void Function();

/// Constant that is removed.
const int removedConst = 2;

/// Constant whose value changes.
const String changedConst = 'one';

/// Variable that is removed.
int removedVar = 3;

/// Variable whose type changes.
int changedVar = 4;

/// Function that is removed.
void removedFn() {}

/// Function that gains a required parameter.
void addRequired(int a) {}

/// Function that loses a parameter.
void dropParam(int a, int b) {}

/// Function whose parameter type changes.
void changeType(int a) {}

/// Function whose positional parameter is renamed.
void renameParam(int first) {}

/// Function whose optional positional parameter becomes required.
void optToReq(int a, [int b = 1]) {}

/// Function whose required parameter becomes optional.
void reqToOpt(int a, [int b = 1]) {}

/// Function whose default changes.
void defaultChanges([int a = 1]) {}

/// Function that gains an optional parameter.
void gainOptional(int a, [int b = 1]) {}

/// Function that gains a named parameter.
void gainNamed(int a, {int extra = 1}) {}

/// Function that loses a named parameter.
void dropNamed(int a, {int flag = 1}) {}

/// Function whose named parameter is renamed.
void renameNamed({int old = 1}) {}

/// Function whose named parameter becomes required.
void namedToRequired({int flag = 1}) {}

/// Function whose required named parameter becomes optional.
void requiredToNamed({int flag = 1}) {}

/// Function whose named parameter default changes.
void namedDefault({int flag = 1}) {}

/// Function whose positional becomes named.
void posToNamed(int a, [int b = 1]) {}

/// Function that gains nullability in a parameter.
void widenParam(int? a) {}

/// Function that loses nullability in a parameter.
void narrowParam(int? a) {}

/// Function whose return type changes.
int changeReturn() => 1;

/// Function whose return becomes nullable.
int returnNullable() => 1;

/// Function whose return stops being nullable.
int returnNonNull() => 1;

/// Function that becomes asynchronous.
int becomesAsync() => 1;

/// Function that becomes synchronous.
Future<int> becomesSync() async => 1;

/// Function that becomes a stream.
Future<int> becomesStream() async => 1;

/// Function whose type parameter bound changes.
T boundChanges<T extends num>(T value) => value;

/// Function that gains a type parameter.
void gainTypeParam<T>(T value) {}

/// Function that loses a type parameter.
void loseTypeParam<T, U>(T a, U b) {}

/// Function that is renamed.
void oldName() {}

/// Typedef that is removed.
typedef RemovedTypedef = void Function();

/// Typedef whose signature changes.
typedef ChangedTypedef = int Function(int a);

/// Typedef that stays.
typedef StaysTypedef = void Function();

/// Class that is removed.
class RemovedClass {
  /// Method of the removed class.
  void run() {}
}

/// Mixin that is removed.
mixin RemovedMixin {
  /// Method of the removed mixin.
  void mix() {}
}

/// Extension that is removed.
extension RemovedExtension on String {
  /// Method of the removed extension.
  int get doubled => length * 2;
}

/// Enum that is removed.
enum RemovedEnum {
  /// Only value.
  only
}

/// Extension type that is removed.
extension type RemovedId(int value) {
  /// Doubles it.
  int get twice => value * 2;
}

/// Mixin with members.
mixin Greeter {
  /// Greets and stays.
  void hello() {}

  /// Mixin method that is removed.
  void goodbye() {}

  /// New mixin method.
  void hi() {}
}

/// Second mixin.
mixin Walker {
  /// Walks.
  void walk() {}
}

/// Mixin restricted to a class.
mixin Restricted on Base {
  /// Method.
  void restricted() {}
}

/// Base class of the hierarchy.
class Base {
  /// Method of the base.
  void baseMethod() {}

  /// Method that moves to a mixin.
  void moves() {}
}

/// Other base class.
class Other {
  /// Method of the other base.
  void otherMethod() {}
}

/// Interface that is implemented.
abstract class Contract {
  /// Required member.
  void required();
}

/// Class whose superclass changes.
class Child extends Base {}

/// Class whose mixin is removed.
class Mixed with Greeter, Walker {}

/// Class whose interface is removed.
class Implementor implements Contract {
  @override
  void required() {}
}

/// Class that becomes abstract.
class WillBeAbstract {
  /// Method.
  void m() {}
}

/// Class that becomes final.
class WillBeFinal {}

/// Class that becomes sealed.
class WillBeSealed {}

/// Class that becomes base.
class WillBeBase {}

/// Class that becomes interface.
class WillBeInterface {}

/// Class that becomes a mixin class.
class WillBeMixinClass {}

/// Abstract class that gains an abstract member.
abstract class GainsAbstract {
  /// Existing member.
  void existing();
}

/// Abstract class that becomes concrete.
class BecomesConcrete {}

/// Class that stays.
class Widget {
  /// New field.
  int freshField = 0;

  /// New static.
  static const int freshStatic = 1;

  /// Constant that stays.
  static const int limit = 10;

  /// Constant that is removed.
  static const int oldLimit = 5;

  /// Constant whose value changes.
  static const int mode = 1;

  /// Static method that is removed.
  static void staticGone() {}

  /// Static method that becomes an instance method.
  static void toInstance() {}

  /// Instance method that becomes static.
  void toStatic() {}

  /// Static variable whose type changes.
  static int staticVar = 1;

  /// Field that is removed.
  int removedField = 0;

  /// Field whose type changes.
  int changedField = 0;

  /// Field that becomes final.
  int becomesFinal = 0;

  /// Final field that becomes mutable.
  final int becomesMutable = 0;

  /// Field that becomes late.
  int? maybe;

  /// Field that becomes nullable.
  int nonNull = 0;

  /// Nullable field that becomes non-nullable.
  int? nullable;

  /// Field that becomes private.
  int toPrivate = 0;

  /// Getter that is removed.
  int get removedGetter => 1;

  /// Setter that is removed.
  set removedSetter(int v) {}

  /// Getter and setter where the setter is removed.
  int get both => 1;

  set both(int v) {}

  /// Field converted to a getter.
  int fieldToGetter = 0;

  /// Getter whose type changes.
  int get typedGetter => 1;

  /// Method that is removed.
  void removeMe() {}

  /// Operator that is removed.
  bool operator <(Widget other) => true;

  /// Operator whose parameter changes.
  int operator [](int index) => index;

  /// Method that is renamed.
  void oldMethod() {}

  /// Method that moves to the superclass-like mixin.
  void moved() {}

  /// Method that gains a required parameter.
  void addRequired(int a) {}

  /// Method whose named parameter is removed.
  void dropNamed({int flag = 1}) {}

  /// Method whose return changes.
  int returns() => 1;

  /// Method that becomes async.
  int async1() => 1;

  /// Method that becomes private.
  void makePrivate() {}

  /// Creates it.
  Widget();

  /// New constructor.
  Widget.fresh();

  /// Named constructor that is removed.
  Widget.removed();

  /// Named constructor that gains a parameter.
  Widget.named(int a);

  /// Factory constructor that is removed.
  factory Widget.fromX() => Widget();

  /// Factory constructor that becomes a generative constructor.
  factory Widget.fact() => Widget();

  /// Generative constructor that becomes a factory.
  Widget.gen();

  /// Constant constructor that stops being const.
  Widget.constant();
}

/// Class with a const constructor.
class Constant {
  /// Const constructor that stops being const.
  const Constant();
}

/// Generic class whose type parameters change.
class Box<T> {
  /// Value.
  T? value;

  /// Method with its own type parameter.
  U convert<U>(U x) => x;
}

/// Generic class whose bound changes.
class Bounded<T extends num> {}

/// Generic class that gains a type parameter.
class Gains<T> {}

/// Generic class that loses a type parameter.
class Loses<T, U> {}

/// Enum whose values change.
enum Kind {
  /// First.
  alpha,

  /// Second that is removed.
  beta,

  /// Third.
  gamma
}

/// Enum whose values are reordered.
enum Order {
  /// Zero.
  zero,

  /// One.
  one,

  /// Two.
  two
}

/// Enum with a field that changes.
enum Level {
  /// Low.
  low(1),

  /// High.
  high(2);

  /// Creates a level.
  const Level(this.rank);

  /// Rank that is removed.
  final int rank;

  /// Method that is removed.
  int doubled() => rank * 2;
}

/// Extension that stays with members that change.
extension StringTools on String {
  /// Getter that stays.
  int get size => length;

  /// Method that is removed.
  String shout() => toUpperCase();

  /// Method that gains a parameter.
  String repeat(int n) => this * n;
}

/// Extension on another type, that changes its target.
extension NumTools on num {
  /// Doubles.
  num twice() => this * 2;
}

/// Extension type whose representation changes.
extension type Id(int value) {
  /// Method that is removed.
  int removedMember() => value;

  /// Method that stays.
  int kept() => value;
}

/// Extension type that gains an implements clause later.
extension type Name(String value) {}

/// Class with a callable and toString change.
class Callable {
  /// Call operator that is removed.
  void call() {}
}

/// Class for non-breaking additions.
class Additive {
  /// Method that gains an optional parameter.
  void gain(int a) {}

  /// Method whose documentation changes, now far longer than before.
  void docOnly() {}

  /// Method that is deprecated later.
  @Deprecated('Use something else.')
  void deprecateMe() {}

  /// Private-by-name method that is renamed.
  void _private() {}

  /// Method that gains a default.
  void relax(int a, int b) {}
}
