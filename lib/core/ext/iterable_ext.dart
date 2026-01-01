extension IterableExt<T> on Iterable<T> {
  List<R> mapIndexed<R>(R Function(int index, T value) toElement) {
    final result = <R>[];
    for (var index = 0; index < length; index++) {
      result.add(toElement(index, elementAt(index)));
    }
    return result;
  }
}
