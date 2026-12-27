library alphanum_comparator;

class AlphanumComparator {
  static bool _isDigit(String ch) {
    return (ch.codeUnitAt(0) >= 48) && (ch.codeUnitAt(0) <= 57);
  }

  static String _getChunk(String s, int sLength, int marker) {
    final StringBuffer chunk = StringBuffer();
    String c = s.substring(marker, marker + 1);
    chunk.write(c);
    marker++;
    if (_isDigit(c)) {
      while (marker < sLength) {
        c = s.substring(marker, marker + 1);
        if (!_isDigit(c)) break;
        chunk.write(c);
        marker++;
      }
    } else {
      while (marker < sLength) {
        c = s.substring(marker, marker + 1);
        if (_isDigit(c)) break;
        chunk.write(c);
        marker++;
      }
    }
    return chunk.toString();
  }

  /// Compare using alphanum algorithm.
  ///
  /// The comparison is case-sensitive by default; pass [ignoreCase] as true
  /// to ignore case differences (e.g. "File10" and "file10" compare as equal).
  ///
  /// The order is ascending by default; pass [descending] as true to reverse it
  /// (e.g. "z10.doc" sorts before "z2.doc").
  ///
  /// Leading and trailing whitespace is ignored (see [String.trim]), so
  /// " z2.doc" sorts before "z10.doc"; whitespace inside the text is kept.
  static int compare(String s1, String s2, {bool ignoreCase = false, bool descending = false}) {
    final int result = _compareAscending(s1, s2, ignoreCase);
    // Single point where the order is reversed.
    return descending ? -result : result;
  }

  static int _compareAscending(String s1, String s2, bool ignoreCase) {
    s1 = s1.trim();
    s2 = s2.trim();
    if (ignoreCase) {
      s1 = s1.toLowerCase();
      s2 = s2.toLowerCase();
    }
    int thisMarker = 0;
    int thatMarker = 0;
    final int s1Length = s1.length;
    final int s2Length = s2.length;

    while (thisMarker < s1Length && thatMarker < s2Length) {
      final String thisChunk = _getChunk(s1, s1Length, thisMarker);
      thisMarker += thisChunk.length;

      final String thatChunk = _getChunk(s2, s2Length, thatMarker);
      thatMarker += thatChunk.length;

      // If both chunks contain numeric characters, sort them numerically
      int result = 0;
      if (_isDigit(thisChunk) && _isDigit(thatChunk)) {
        // Simple chunk comparison by length.
        final int thisChunkLength = thisChunk.length;
        result = thisChunkLength - thatChunk.length;
        // If equal, the first different number counts
        if (result == 0) {
          for (int i = 0; i < thisChunkLength; i++) {
            result = thisChunk.codeUnitAt(i) - thatChunk.codeUnitAt(i);
            if (result != 0) {
              return result;
            }
          }
        }
      } else {
        result = thisChunk.compareTo(thatChunk);
      }

      if (result != 0) return result;
    }

    return s1Length - s2Length;
  }

  /// Compare using alphanum algorithm, ignoring case differences.
  ///
  /// Pass [descending] as true to reverse the order.
  static int compareIgnoreCase(String s1, String s2, {bool descending = false}) {
    return compare(s1, s2, ignoreCase: true, descending: descending);
  }

  /// Compare using alphanum algorithm, but sort strings starting with a number firsts.
  ///
  /// With [descending] set to true, strings starting with a number still come
  /// first: only the order within the numeric group and within the
  /// non-numeric group is reversed.
  static int compareNumFirsts(String s1, String s2, {bool descending = false}) {
    RegExp numberRegEx = RegExp(r'[0-9]');
    bool isS1startWithNumber = s1.startsWith(numberRegEx);
    bool isS2startWithNumber = s2.startsWith(numberRegEx);

    // Numbers always go first, regardless of [descending].
    if (isS1startWithNumber && !isS2startWithNumber) {
      return -1;
    } else if (isS2startWithNumber && !isS1startWithNumber) {
      return 1;
    }
    return compare(s1, s2, descending: descending);
  }

  /// Sort [list] in place using alphanum algorithm and return the same list for chaining.
  ///
  /// Uses [compare] with the given [ignoreCase] and [descending] options
  /// (both false by default: case-sensitive, ascending order).
  /// A null list is returned unchanged.
  ///
  /// ```dart
  /// final files = AlphanumComparator.sortList(["z10.doc", "Z2.doc", "z1.doc"], ignoreCase: true);
  /// // ["z1.doc", "Z2.doc", "z10.doc"]
  ///
  /// AlphanumComparator.sortList(files, ignoreCase: true, descending: true);
  /// // ["z10.doc", "Z2.doc", "z1.doc"]
  /// ```
  static T sortList<T extends List<String>?>(T list, {bool ignoreCase = false, bool descending = false}) {
    list?.sort((a, b) => compare(a, b, ignoreCase: ignoreCase, descending: descending));
    return list;
  }

  /// Return true if [list] is already sorted in ascending alphanum order.
  ///
  /// Uses [compare] with its defaults (case-sensitive, ascending order);
  /// consecutive equal elements are allowed. An empty list or a list with a
  /// single element is considered sorted.
  ///
  /// ```dart
  /// AlphanumComparator.isSorted(["a1", "a2", "a10"]); // true
  /// AlphanumComparator.isSorted(["a10", "a2"]); // false
  /// ```
  static bool isSorted(List<String> list) {
    for (int i = 0; i < list.length - 1; i++) {
      if (compare(list[i], list[i + 1]) > 0) return false;
    }
    return true;
  }
}
