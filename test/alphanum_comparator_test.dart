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

      // Leading zeros don't affect the numeric value: equal values compare as 0,
      // so their relative order after sorting is not specified.
      expect(items.sublist(0, 3).toSet(), {"Item 1", "Item 01", "Item 001"});
      expect(items.sublist(3).toSet(), {"Item 2", "Item 02"});
      expect(AlphanumComparator.compare("Item 01", "Item 1"), 0);
      expect(AlphanumComparator.compare("Item 01", "Item 2"), lessThan(0));
      expect(AlphanumComparator.compare("Item 001", "Item 02"), lessThan(0));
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

  group('Decimal number sorting', () {
    test('Client reported case: decimal values sorted by numeric value', () {
      final List<String> items = ["1.2", "1.22", "1.21"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["1.2", "1.21", "1.22"]);
    });

    test('Comma as decimal separator', () {
      final List<String> items = ["1,2", "1,22", "1,21"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["1,2", "1,21", "1,22"]);
    });

    test('Decimal numbers within complex strings', () {
      final List<String> items = ["file_v1.10_final", "file_v1.2_final", "file_v1.21_final"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["file_v1.10_final", "file_v1.2_final", "file_v1.21_final"]);
    });

    test('Trailing zeros do not change the decimal value', () {
      expect(AlphanumComparator.compare("1.2", "1.20"), 0);
      expect(AlphanumComparator.compare("1.20", "1.2"), 0);
      expect(AlphanumComparator.compare("1,2", "1.20"), 0);
      expect(AlphanumComparator.compare("1.20", "1.1"), greaterThan(0));
      expect(AlphanumComparator.compare("1.1", "1.20"), lessThan(0));
    });

    test('Equivalent decimals followed by more characters', () {
      expect(AlphanumComparator.compare("1.200", "1.2a"), lessThan(0));
      expect(AlphanumComparator.compare("1.2a", "1.200"), greaterThan(0));
      expect(AlphanumComparator.compare("v1.20_final", "v1.2_final"), 0);
    });

    test('Leading zeros do not change the numeric value', () {
      expect(AlphanumComparator.compare("01.2", "1.20"), 0);
      expect(AlphanumComparator.compare("01,2", "1.2"), 0);
      expect(AlphanumComparator.compare("01.2", "2.0"), lessThan(0));
      expect(AlphanumComparator.compare("2.0", "01.2"), greaterThan(0));
      expect(AlphanumComparator.compare("01", "1"), 0);
      expect(AlphanumComparator.compare("2", "01"), greaterThan(0));
      expect(AlphanumComparator.compare("0.5", "00.50"), 0);
      expect(AlphanumComparator.compare("00.5", "1"), lessThan(0));
    });

    test('Integers and decimals with leading zeros are ordered transitively', () {
      final List<String> items = ["01", "2", "1.5", "10", "01.5", "1", "01.2", "1.20", "2.0", "002", "0.9"];
      for (final String a in items) {
        for (final String b in items) {
          expect(AlphanumComparator.compare(a, b).sign, -AlphanumComparator.compare(b, a).sign);
          for (final String c in items) {
            final int ab = AlphanumComparator.compare(a, b);
            final int bc = AlphanumComparator.compare(b, c);
            if (ab <= 0 && bc <= 0) {
              final int ac = AlphanumComparator.compare(a, c);
              if (ab < 0 || bc < 0) {
                expect(ac, lessThan(0), reason: '$a <= $b <= $c');
              } else {
                expect(ac, 0, reason: '$a == $b == $c');
              }
            }
          }
        }
      }

      items.sort(AlphanumComparator.compare);
      // Sorted by numeric value; equal values may appear in any order.
      expect(items.first, "0.9");
      expect(items.sublist(1, 3).toSet(), {"1", "01"});
      expect(items.sublist(3, 5).toSet(), {"01.2", "1.20"});
      expect(items.sublist(5, 7).toSet(), {"1.5", "01.5"});
      expect(items.sublist(7, 10).toSet(), {"2", "2.0", "002"});
      expect(items.last, "10");
    });

    test('1.9 is greater than 1.10 when compared as decimals', () {
      expect(AlphanumComparator.compare("1.9", "1.10"), greaterThan(0));
      expect(AlphanumComparator.compare("1.10", "1.9"), lessThan(0));

      final List<String> items = ["1.9", "1.10"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["1.10", "1.9"]);
    });

    test('Non-decimal dotted strings keep previous behaviour', () {
      final List<String> items = ["file10.txt", "file1.txt", "file2.txt"];
      items.sort(AlphanumComparator.compare);

      expect(items, ["file1.txt", "file2.txt", "file10.txt"]);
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
}
