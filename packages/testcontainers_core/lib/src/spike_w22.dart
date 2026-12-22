/// Class that gains members.
class W22Host {
  /// Existing method.
  void one() {}

  /// Two.
  void two() {}

  /// Named constructor.
  W22Host.named();

  /// Default constructor.
  W22Host();

  /// Factory constructor.
  factory W22Host.make() => W22Host();

  /// Computed value.
  int get value => 1;

  /// Addition operator.
  W22Host operator +(W22Host other) => this;
}

/// Mixin that gains a method.
mixin W22Mix {
  /// Existing method.
  void one() {}

  /// Two.
  void two() {}
}

/// Class whose positional parameter becomes optional.
class W22Opt {
  /// Method whose required positional parameter becomes optional.
  void req([int a = 0]) {}

  /// Method whose required named parameter becomes optional.
  void named({int a = 0}) {}

  /// Method whose parameter widens.
  void widen(num a) {}

  /// Method whose return narrows.
  int narrow() => 1;

  /// Method that gains an optional named parameter.
  void gains(int a, {int b = 0}) {}

  /// Method that gains an optional positional parameter.
  void gainsPos(int a, [int b = 0]) {}
}

/// Interface that is newly implemented.
class W22Iface {}

/// Class that gains an implements clause.
class W22Impl implements W22Iface {}

/// Class that gains a deprecation.
@Deprecated('Use something else')
class W22Dep {}

/// Class with a final field that becomes a normal field.
class W22Final {
  /// The value.
  int v = 1;
}

/// Class with a getter that gains a setter.
class W22Setter {
  int _x = 0;

  /// The value.
  int get x => _x;

  /// The value.
  set x(int value) => _x = value;
}

/// Class that gains a private member.
class W22Priv {
  /// The value.
  int a = 0;

  // ignore: unused_field
  int _hidden = 1;
}

/// Extension that gains a method.
extension W22Ext on String {
  /// Existing method.
  int w22Len() => length;

  /// Added method.
  int w22Twice() => length * 2;
}

/// Class that gains a static constant.
class W22Consts {
  /// First.
  static const int a = 1;

  /// Second.
  static const int b = 2;
}

/// Class with a doc-only change that now says much more about what it does.
class W22Doc {
  /// Method that also has a longer description now.
  void m() {}
}

/// Function that is removed.
void w22Gone() {}

/// Class that loses a method.
class W22Methods {
  /// Alpha.
  void alpha() {}

  /// Beta.
  void beta() {}
}

/// Function whose parameter type changes.
void w22ParamType(int a) {}

/// Function whose return type changes.
int w22Return() => 1;

/// Function that gains a required positional parameter.
void w22NeedsArg(int a) {}

/// Function that gains a required named parameter.
void w22NeedsNamed({int? a}) {}

/// Enum that loses a value.
enum W22Level {
  /// Low.
  low,

  /// Mid.
  mid,

  /// High.
  high,
}

/// Class that loses a named constructor.
class W22Ctor {
  /// Default constructor.
  W22Ctor();

  /// Named constructor.
  W22Ctor.named();
}

/// Class whose field type changes.
class W22Field {
  /// The count.
  int count = 0;
}

/// Class that is removed.
class W22Removed {}

/// Function whose named parameter becomes required.
void w22Required({int a = 0}) {}

/// Class that gains an abstract method.
abstract class W22Abstract {
  /// A.
  void a();
}

/// Class that stops implementing an interface.
class W22Drops implements Comparable<int> {
  @override
  int compareTo(int other) => 0;
}

/// Class whose method becomes static.
class W22Static {
  /// Make.
  void make() {}
}

/// Constant whose type changes.
const int w22Const = 1;

/// Function that loses a positional parameter.
void w22Drop(int a, int b) {}

/// Alias that is removed.
typedef W22Alias = List<int>;

/// Extension whose method is removed.
extension W22ExtGone on int {
  /// Kept.
  int w22Kept() => this;

  /// Dropped.
  int w22Dropped() => this;
}

/// Class that gains a type parameter.
class W22Gen<T> {}

/// Function whose positional parameter becomes named.
void w22Named(int a) {}

/// Brand new function.
void w22NewFn() {}

/// Brand new class.
class W22NewClass {}

/// Brand new mixin.
mixin W22NewMixin {}

/// Brand new enum.
enum W22NewEnum {
  /// One.
  one,
}

/// Brand new alias.
typedef W22NewAlias = Map<String, int>;

/// Brand new extension.
extension W22NewExt on int {
  /// Doubles it.
  int w22Double() => this * 2;
}
