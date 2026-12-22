/// Class that gains members.
class W22Host {
  /// Existing method.
  void one() {}
}

/// Mixin that gains a method.
mixin W22Mix {
  /// Existing method.
  void one() {}
}

/// Class whose positional parameter becomes optional.
class W22Opt {
  /// Method whose required positional parameter becomes optional.
  void req(int a) {}

  /// Method whose required named parameter becomes optional.
  void named({required int a}) {}

  /// Method whose parameter widens.
  void widen(int a) {}

  /// Method whose return narrows.
  num narrow() => 1;

  /// Method that gains an optional named parameter.
  void gains(int a) {}

  /// Method that gains an optional positional parameter.
  void gainsPos(int a) {}
}

/// Interface that is newly implemented.
class W22Iface {}

/// Class that gains an implements clause.
class W22Impl {}

/// Class that gains a deprecation.
class W22Dep {}

/// Class with a final field that becomes a normal field.
class W22Final {
  /// The value.
  final int v = 1;
}

/// Class with a getter that gains a setter.
class W22Setter {
  int _x = 0;

  /// The value.
  int get x => _x;
}

/// Class that gains a private member.
class W22Priv {
  /// The value.
  int a = 0;
}

/// Extension that gains a method.
extension W22Ext on String {
  /// Existing method.
  int w22Len() => length;
}

/// Class that gains a static constant.
class W22Consts {
  /// First.
  static const int a = 1;
}

/// Class with a doc-only change.
class W22Doc {
  /// Method.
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
