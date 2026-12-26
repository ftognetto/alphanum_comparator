import 'package:alphanum_comparator/alphanum_comparator.dart';
import 'package:test/test.dart';

void main() {
  group('Basic sorting functionality', () {
    test('Simple numeric suffix sorting', () {
      final List<String> items = ["Hello 1", "Hello 3", "Hello 10", "Hello 2"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["Hello 1", "Hello 2", "Hello 3", "Hello 10"]);
    });

    test('Mixed prefix sorting', () {
      final List<String> items = ["1A", "9A", "2A", "A1", "A10", "A2"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["1A", "2A", "9A", "A1", "A2", "A10"]);
    });

    test('Mixed numeric and alphabetic sorting', () {
      final List<String> items = ["1A", "10A", "2A", "A1", "A10", "A2"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["1A", "2A", "10A", "A1", "A2", "A10"]);
    });

    test('compareNumFirsts places numbers first', () {
      final List<String> items = ["1A", "10A", "2A", "A1", "A10", "A2"];
      items.sort(AlphanumComparator.compareNumFirsts);

      expect(items, ["1A", "2A", "10A", "A1", "A2", "A10"]);
    });
  });

  group('Advanced sorting scenarios', () {
    test('Multi-digit numbers in different positions', () {
      final List<String> items = ["file10.txt", "file1.txt", "file123.txt", "file2.txt", "file20.txt"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["file1.txt", "file2.txt", "file10.txt", "file20.txt", "file123.txt"]);
    });
  });

  group('Edge cases', () {
    test('Empty strings and null values', () {
      final List<String> items = ["", "A", "", "1", "B"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["", "", "1", "A", "B"]);
    });

    test('Identical strings', () {
      final List<String> items = ["Same", "Same", "Same", "Different", "Same"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["Different", "Same", "Same", "Same", "Same"]);
    });

    test('Single characters', () {
      final List<String> items = ["Z", "1", "a", "A", "9", "z"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["1", "9", "A", "Z", "a", "z"]);
    });

    test('Mixed case strings', () {
      final List<String> items = ["aAA", "AAa", "aaa", "AaA", "AAA"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["AAA", "AAa", "AaA", "aAA", "aaa"]);
    });
  });

  group('Special sorting cases', () {
    test('Strings with leading zeros', () {
      final List<String> items = ["Item 01", "Item 1", "Item 001", "Item 02", "Item 2"];
      items.sort(AlphanumComparator.compare);

      // Note: In most natural sort implementations, the number of leading zeros doesn't affect the order
      expect(items, [
        "Item 1",
        "Item 2",
        "Item 01",
        "Item 02",
        "Item 001",
      ]);
    });

    test('File paths and URLs', () {
      final List<String> items = [
        "/folder/file1.txt",
        "/folder/file10.txt",
        "/folder/file2.txt",
        "http://example.com/page1",
        "http://example.com/page10",
        "http://example.com/page2"
      ];
      items.sort(AlphanumComparator.compare);

      expect(items, [
        "/folder/file1.txt",
        "/folder/file2.txt",
        "/folder/file10.txt",
        "http://example.com/page1",
        "http://example.com/page2",
        "http://example.com/page10"
      ]);
    });

    test('Strings with multiple number sequences', () {
      final List<String> items = ["Section 2, Page 10", "Section 2, Page 2", "Section 10, Page 1", "Section 1, Page 10", "Section 1, Page 1"];
      items.sort(AlphanumComparator.compare);

      expect(items, [
        "Section 1, Page 1",
        "Section 1, Page 10",
        "Section 2, Page 2",
        "Section 2, Page 10",
        "Section 10, Page 1",
      ]);
    });
  });

  group('compareNumFirsts specific tests', () {
    test('Basic numeric-first sorting', () {
      final List<String> items = ["B1", "1B", "A2", "2A", "C10", "10C"];
      items.sort(AlphanumComparator.compareNumFirsts);

      expect(items, ["1B", "2A", "10C", "A2", "B1", "C10"]);
    });
  });

  group('compareIgnoreCase specific tests', () {
    test('Mixed case with numeric suffixes', () {
      final List<String> items = ["b2", "A10", "a2", "B1"];
      items.sort(AlphanumComparator.compareIgnoreCase);

      expect(items, ["a2", "A10", "B1", "b2"]);
    });

    test('Strings differing only by case are equal', () {
      expect(AlphanumComparator.compareIgnoreCase("Hello 10", "hELLO 10"), 0);
      expect(AlphanumComparator.compareIgnoreCase("abc", "ABC"), 0);
    });

    test('Numbers are compared by value', () {
      final List<String> items = ["FILE10.txt", "file2.TXT", "File1.txt", "fIlE20.txt"];
      items.sort(AlphanumComparator.compareIgnoreCase);

      expect(items, ["File1.txt", "file2.TXT", "FILE10.txt", "fIlE20.txt"]);
    });

    test('Letters are ordered regardless of case', () {
      final List<String> items = ["Z", "a", "B", "y", "1"];
      items.sort(AlphanumComparator.compareIgnoreCase);

      expect(items, ["1", "a", "B", "y", "Z"]);
    });
  });

  group('compare ignoreCase option', () {
    test('Case-sensitive by default', () {
      expect(AlphanumComparator.compare("File10", "file10"), isNot(0));
      expect(AlphanumComparator.compare("File10", "file10", ignoreCase: false), isNot(0));
      expect(AlphanumComparator.compare("File10", "file10"), lessThan(0));
    });

    test('Default sorting is unchanged with mixed-case prefixes', () {
      final List<String> items = ["file2", "File10", "file10", "File2"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["File2", "File10", "file2", "file10"]);
    });

    test('Strings differing only by case are equal with ignoreCase', () {
      expect(AlphanumComparator.compare("File10", "file10", ignoreCase: true), 0);
      expect(AlphanumComparator.compare("FILE10.TXT", "file10.txt", ignoreCase: true), 0);
    });

    test('Alphabetic prefix ignores case, numeric part compared by value', () {
      expect(AlphanumComparator.compare("File10", "file2", ignoreCase: true), greaterThan(0));
      expect(AlphanumComparator.compare("file2", "File10", ignoreCase: true), lessThan(0));
      expect(AlphanumComparator.compare("FILE1", "file2", ignoreCase: true), lessThan(0));
    });

    test('Sorting with mixed-case prefixes and numeric parts', () {
      final List<String> items = ["File10", "file2", "FILE1", "Image3", "image20", "IMAGE1"];
      items.sort((a, b) => AlphanumComparator.compare(a, b, ignoreCase: true));

      expect(items, ["FILE1", "file2", "File10", "IMAGE1", "Image3", "image20"]);
    });

    test('Consistent with compareIgnoreCase', () {
      const List<List<String>> pairs = [
        ["File10", "file10"],
        ["File10", "file2"],
        ["a2", "A10"],
        ["Z", "a"],
      ];
      for (final List<String> pair in pairs) {
        expect(
          AlphanumComparator.compare(pair[0], pair[1], ignoreCase: true),
          AlphanumComparator.compareIgnoreCase(pair[0], pair[1]),
        );
      }
    });

    test('Usable as a tear-off without the option', () {
      final int Function(String, String) comparator = AlphanumComparator.compare;

      expect(comparator("A2", "A10"), lessThan(0));
    });
  });

  group('sortList specific tests', () {
    test('Case-sensitive sorting by default, consistent with compare', () {
      final List<String> items = ["b2", "A10", "a2", "B1", "A2"];
      final List<String> expected = List.of(items)..sort(AlphanumComparator.compare);
      AlphanumComparator.sortList(items);

      expect(items, ["A2", "A10", "B1", "a2", "b2"]);
      expect(items, expected);
    });

    test('Case-insensitive sorting with ignoreCase', () {
      final List<String> items = ["b2", "A10", "a2", "B1"];
      AlphanumComparator.sortList(items, ignoreCase: true);

      expect(items, ["a2", "A10", "B1", "b2"]);
    });

    test('Sorts in place and returns the same list', () {
      final List<String> items = ["Item 10", "Item 2", "Item 1"];
      final List<String> result = AlphanumComparator.sortList(items);

      expect(identical(result, items), isTrue);
      expect(result, ["Item 1", "Item 2", "Item 10"]);
    });

    test('Empty list', () {
      final List<String> items = [];

      expect(AlphanumComparator.sortList(items), isEmpty);
      expect(AlphanumComparator.sortList(items, ignoreCase: true), isEmpty);
    });

    test('Single element', () {
      expect(AlphanumComparator.sortList(["A1"]), ["A1"]);
      expect(AlphanumComparator.sortList(["A1"], ignoreCase: true), ["A1"]);
    });

    test('Null list is returned unchanged', () {
      const List<String>? items = null;

      expect(AlphanumComparator.sortList(items), isNull);
      expect(AlphanumComparator.sortList(items, ignoreCase: true), isNull);
    });
  });

  group('Leading and trailing whitespace', () {
    test('Leading spaces are ignored', () {
      expect(AlphanumComparator.compare(" z2.doc", "z10.doc"), lessThan(0));
      expect(AlphanumComparator.compare("   z2.doc", "z2.doc"), 0);
    });

    test('Trailing spaces are ignored', () {
      expect(AlphanumComparator.compare("z10.doc ", "z10.doc"), 0);
      expect(AlphanumComparator.compare("z2.doc", "z10.doc   "), lessThan(0));
    });

    test('Leading and trailing spaces are ignored', () {
      expect(AlphanumComparator.compare("  z10.doc  ", "z10.doc"), 0);
      expect(AlphanumComparator.compare(" z2.doc ", "  z10.doc  "), lessThan(0));
    });

    test('Tabs and newlines at the edges are ignored', () {
      expect(AlphanumComparator.compare("\tz10.doc\n", "z10.doc"), 0);
      expect(AlphanumComparator.compare("\r\n z2.doc\t", "z10.doc"), lessThan(0));
    });

    test('Strings without spaces are unchanged', () {
      expect(AlphanumComparator.compare("z2.doc", "z10.doc"), lessThan(0));
      expect(AlphanumComparator.compare("z10.doc", "z2.doc"), greaterThan(0));
      expect(AlphanumComparator.compare("z10.doc", "z10.doc"), 0);
    });

    test('Multiple inner spaces are kept', () {
      expect(AlphanumComparator.compare("Item  1", "Item 1"), isNot(0));
      expect(AlphanumComparator.compare("Item  1", "Item 1"), greaterThan(0));
      expect(AlphanumComparator.compare(" Item  1 ", "Item  1"), 0);
      expect(AlphanumComparator.compare("z 2.doc", "z2.doc"), isNot(0));
    });

    test('Works together with ignoreCase', () {
      expect(AlphanumComparator.compare(" Z10.DOC ", "z10.doc", ignoreCase: true), 0);
      expect(AlphanumComparator.compareIgnoreCase(" Z2.doc", "z10.doc "), lessThan(0));
    });

    test('Sorting a list with stray spaces', () {
      final List<String> items = ["z10.doc ", " z2.doc", "z1.doc", "  z3.doc  "];
      items.sort(AlphanumComparator.compare);

      expect(items, ["z1.doc", " z2.doc", "  z3.doc  ", "z10.doc "]);
    });

    test('Whitespace-only strings compare as empty', () {
      expect(AlphanumComparator.compare("   ", ""), 0);
      expect(AlphanumComparator.compare(" \t ", "A"), lessThan(0));
    });
  });

  // Add new group for specific implementation details and corner cases
  group('Implementation specific tests', () {
    test('Very long numbers', () {
      final List<String> items = ["File 9999999999999999", "File 1000000000000000", "File 1000000000000001"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["File 1000000000000000", "File 1000000000000001", "File 9999999999999999"]);
    });

    test('Unicode characters', () {
      final List<String> items = [
        "Item 1 \u00E9", // é
        "Item 1 \u00E0", // à
        "Item 2 \u00E9", // é
        "Item 10 \u00E0" // à
      ];
      items.sort(AlphanumComparator.compare);

      expect(items, [
        "Item 1 \u00E0", // à
        "Item 1 \u00E9", // é
        "Item 2 \u00E9", // é
        "Item 10 \u00E0" // à
      ]);
    });
  });

  group('Regression tests', () {
    test('Strings that only differ by a single digit', () {
      final List<String> items = ["abc1def", "abc2def", "abc10def"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["abc1def", "abc2def", "abc10def"]);
    });

    test('Different casing with numbers', () {
      final List<String> items = ["ABC1", "abc2", "ABC10", "abc20"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["ABC1", "ABC10", "abc2", "abc20"]);
    });

    test('Numeric strings right at the edge of string length', () {
      final List<String> items = ["A1", "A2", "A10", "B", "A"];
      items.sort(AlphanumComparator.compare);

      expect(items, [
        "A",
        "A1",
        "A2",
        "A10",
        "B",
      ]);
    });
  });

  group('Descending order', () {
    const List<List<String>> pairs = [
      ["z2.doc", "z10.doc"],
      ["z10.doc", "z2.doc"],
      ["z10.doc", "z10.doc"],
      ["File10", "file10"],
      ["Item 01", "Item 1"],
      ["A", "A1"],
      ["", "B"],
      ["1A", "A1"],
    ];

    test('Default is ascending, same as descending: false', () {
      for (final List<String> pair in pairs) {
        expect(
          AlphanumComparator.compare(pair[0], pair[1]),
          AlphanumComparator.compare(pair[0], pair[1], descending: false),
        );
        expect(
          AlphanumComparator.compareIgnoreCase(pair[0], pair[1]),
          AlphanumComparator.compareIgnoreCase(pair[0], pair[1], descending: false),
        );
        expect(
          AlphanumComparator.compareNumFirsts(pair[0], pair[1]),
          AlphanumComparator.compareNumFirsts(pair[0], pair[1], descending: false),
        );
      }
      expect(AlphanumComparator.compare("z2.doc", "z10.doc"), lessThan(0));
    });

    test('compare with descending reverses the sign of the result', () {
      for (final List<String> pair in pairs) {
        expect(
          AlphanumComparator.compare(pair[0], pair[1], descending: true),
          -AlphanumComparator.compare(pair[0], pair[1]),
        );
        expect(
          AlphanumComparator.compare(pair[0], pair[1], ignoreCase: true, descending: true),
          -AlphanumComparator.compare(pair[0], pair[1], ignoreCase: true),
        );
      }
    });

    test('Equal strings stay equal', () {
      expect(AlphanumComparator.compare("z10.doc", "z10.doc", descending: true), 0);
      expect(AlphanumComparator.compare("File10", "file10", ignoreCase: true, descending: true), 0);
    });

    test('Sorting with compare in descending order', () {
      final List<String> items = ["Hello 1", "Hello 3", "Hello 10", "Hello 2"];
      items.sort((a, b) => AlphanumComparator.compare(a, b, descending: true));

      expect(items, ["Hello 10", "Hello 3", "Hello 2", "Hello 1"]);
    });

    test('Descending is the reverse of ascending', () {
      final List<String> items = ["Section 2, Page 10", "Section 2, Page 2", "Section 10, Page 1", "Section 1, Page 10", "Section 1, Page 1", "A", "A1", ""];
      final List<String> ascending = List.of(items)..sort(AlphanumComparator.compare);
      final List<String> descending = List.of(items)..sort((a, b) => AlphanumComparator.compare(a, b, descending: true));

      expect(descending, ascending.reversed.toList());
    });

    test('Case-sensitive by default in descending order', () {
      final List<String> items = ["file2", "File10", "file10", "File2"];
      items.sort((a, b) => AlphanumComparator.compare(a, b, descending: true));

      expect(items, ["file10", "file2", "File10", "File2"]);
    });

    test('Combined with ignoreCase', () {
      final List<String> items = ["File10", "file2", "FILE1", "Image3", "image20", "IMAGE1"];
      items.sort((a, b) => AlphanumComparator.compare(a, b, ignoreCase: true, descending: true));

      expect(items, ["image20", "Image3", "IMAGE1", "File10", "file2", "FILE1"]);
    });

    test('compareIgnoreCase with descending', () {
      final List<String> items = ["FILE10.txt", "file2.TXT", "File1.txt", "fIlE20.txt"];
      items.sort((a, b) => AlphanumComparator.compareIgnoreCase(a, b, descending: true));

      expect(items, ["fIlE20.txt", "FILE10.txt", "file2.TXT", "File1.txt"]);
      expect(AlphanumComparator.compareIgnoreCase("abc", "ABC", descending: true), 0);
    });

    test('Leading and trailing whitespace is still ignored', () {
      expect(AlphanumComparator.compare(" z2.doc", "z10.doc", descending: true), greaterThan(0));
      expect(AlphanumComparator.compare("  z10.doc  ", "z10.doc", descending: true), 0);
      expect(AlphanumComparator.compareIgnoreCase(" Z2.doc", "z10.doc ", descending: true), greaterThan(0));

      final List<String> items = ["z10.doc ", " z2.doc", "z1.doc", "  z3.doc  "];
      items.sort((a, b) => AlphanumComparator.compare(a, b, descending: true));

      expect(items, ["z10.doc ", "  z3.doc  ", " z2.doc", "z1.doc"]);
    });

    test('compareNumFirsts keeps numbers first and reverses each group', () {
      final List<String> items = ["B1", "1B", "A2", "2A", "C10", "10C"];
      items.sort((a, b) => AlphanumComparator.compareNumFirsts(a, b, descending: true));

      expect(items, ["10C", "2A", "1B", "C10", "B1", "A2"]);
    });

    test('compareNumFirsts with descending on mixed values', () {
      final List<String> items = ["1A", "10A", "2A", "A1", "A10", "A2"];
      items.sort((a, b) => AlphanumComparator.compareNumFirsts(a, b, descending: true));

      expect(items, ["10A", "2A", "1A", "A10", "A2", "A1"]);
      expect(AlphanumComparator.compareNumFirsts("1Z", "A1", descending: true), lessThan(0));
      expect(AlphanumComparator.compareNumFirsts("A1", "1Z", descending: true), greaterThan(0));
    });

    test('sortList in descending order', () {
      final List<String> items = ["b2", "A10", "a2", "B1", "A2"];
      final List<String> result = AlphanumComparator.sortList(items, descending: true);

      expect(identical(result, items), isTrue);
      expect(items, ["b2", "a2", "B1", "A10", "A2"]);
    });

    test('sortList combining descending and ignoreCase', () {
      final List<String> items = ["b2", "A10", "a2", "B1"];
      AlphanumComparator.sortList(items, ignoreCase: true, descending: true);

      expect(items, ["b2", "B1", "A10", "a2"]);
    });

    test('sortList with descending: false matches the default', () {
      final List<String> items = ["b2", "A10", "a2", "B1", "A2"];
      final List<String> expected = List.of(items)..sort(AlphanumComparator.compare);

      expect(AlphanumComparator.sortList(List.of(items), descending: false), expected);
      expect(AlphanumComparator.sortList(List.of(items)), expected);
    });

    test('sortList with descending on null, empty and single-element lists', () {
      const List<String>? nullList = null;

      expect(AlphanumComparator.sortList(nullList, descending: true), isNull);
      expect(AlphanumComparator.sortList(nullList, ignoreCase: true, descending: true), isNull);
      expect(AlphanumComparator.sortList(<String>[], descending: true), isEmpty);
      expect(AlphanumComparator.sortList(["A1"], ignoreCase: true, descending: true), ["A1"]);
    });

    test('All comparators are still usable as tear-offs', () {
      final List<int Function(String, String)> comparators = [
        AlphanumComparator.compare,
        AlphanumComparator.compareIgnoreCase,
        AlphanumComparator.compareNumFirsts,
      ];
      for (final int Function(String, String) comparator in comparators) {
        final List<String> items = ["A10", "A2", "A1"]..sort(comparator);

        expect(items, ["A1", "A2", "A10"]);
      }
    });
  });

  group('isSorted', () {
    test('Empty list is sorted', () {
      expect(AlphanumComparator.isSorted(<String>[]), isTrue);
    });

    test('Single-element list is sorted', () {
      expect(AlphanumComparator.isSorted(["a10"]), isTrue);
    });

    test('Sorted list with multi-digit numbers', () {
      expect(AlphanumComparator.isSorted(["a1", "a2", "a10"]), isTrue);
      expect(AlphanumComparator.isSorted(["z1.doc", "z2.doc", "z10.doc", "z20.doc", "z100.doc", "z102.doc"]), isTrue);
    });

    test('Unsorted list with multi-digit numbers', () {
      expect(AlphanumComparator.isSorted(["a10", "a2"]), isFalse);
      expect(AlphanumComparator.isSorted(["a1", "a2", "a10", "a9"]), isFalse);
    });

    test('Lexicographic order is not alphanum order', () {
      final List<String> items = ["z2.doc", "z100.doc", "z10.doc", "z1.doc"]..sort();

      expect(items, ["z1.doc", "z10.doc", "z100.doc", "z2.doc"]);
      expect(AlphanumComparator.isSorted(items), isFalse);
    });

    test('Equal consecutive elements are allowed', () {
      expect(AlphanumComparator.isSorted(["a1", "a2", "a2", "a10"]), isTrue);
    });

    test('Comparison is case-sensitive, same as compare', () {
      expect(AlphanumComparator.isSorted(["Z2.doc", "z1.doc", "z10.doc"]), isTrue);
      expect(AlphanumComparator.isSorted(["z1.doc", "Z2.doc", "z10.doc"]), isFalse);
    });

    test('A list sorted with sortList is sorted', () {
      final List<String> items = ["b2", "A10", "a2", "B1", "a10", "a1"];

      expect(AlphanumComparator.isSorted(items), isFalse);
      expect(AlphanumComparator.isSorted(AlphanumComparator.sortList(items)), isTrue);
    });
  });
}
