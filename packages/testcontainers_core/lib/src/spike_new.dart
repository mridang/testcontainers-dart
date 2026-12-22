/// Mixin restricted to a class.
mixin NbOn on NbBaseA {}

/// First base.
class NbBaseA {}

/// Second base.
class NbBaseB {}

/// Alias whose target changes.
typedef NbAlias = List<int>;

/// Generic base.
class NbGen<T> {}

/// Class whose generic superclass argument changes.
class NbGenChild extends NbGen<int> {}

/// Generic interface.
abstract class NbCmp<T> {}

/// Class whose generic interface argument changes.
abstract class NbCmpImpl implements NbCmp<int> {}

/// Class with a static constant whose type changes.
class NbStatics {
  /// Constant.
  static const int sc = 1;

  /// Field that becomes static.
  int becomesStatic = 0;

  /// Static method that loses a parameter.
  static void sm(int a, int b) {}

  /// Method that becomes a getter.
  int asGetter() => 1;

  /// Concrete method that becomes abstract.
  void concrete() {}

  /// Index-assignment operator that is removed.
  void operator []=(int i, int v) {}

  /// Method whose type parameter bound tightens.
  U conv<U>(U x) => x;

  /// Method whose return widens.
  List<int> widenRet() => [];

  /// Method returning a future that becomes FutureOr.
  Future<int> futureRet() async => 1;

  /// Method whose parameter becomes a function type.
  void takes(int cb) {}
}

/// Class with a constructor whose named parameter becomes required.
class NbCtor {
  /// Constructor.
  NbCtor({int a = 0});

  /// Named constructor whose parameter type changes.
  NbCtor.named(int a);
}

/// Enum that implements an interface.
enum NbEnumImpl implements NbMarker2 {
  /// Value.
  v(1);

  /// Creates it.
  const NbEnumImpl(this.n);

  /// Number.
  final int n;
}

/// Marker.
abstract class NbMarker2 {}

/// Extension type that implements a type.
extension type NbExtType(int value) implements Object {}

/// Mixin that becomes a class.
mixin NbMixinToClass {}

/// Enum that becomes a class.
enum NbEnumToClass {
  /// Only.
  only
}

/// Top-level getter that is removed.
int get nbTopGetter => 1;

/// Top-level setter that is removed.
set nbTopSetter(int v) {}

/// Top-level variable whose type changes.
final List<int> nbTopList = [];

/// Abstract class whose method return type changes.
abstract class NbRet {
  /// Method.
  int m();
}

/// Function that gains a required named parameter.
void nbAddRequiredNamed({int a = 0}) {}
