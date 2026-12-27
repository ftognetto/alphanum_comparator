# alphanum_comparator

Porting of "The Alphanum Algorithm" in Dart.

# The Problem
Look at most sorted list of filenames, product names, or any other text that contains alphanumeric characters - both letters and numbers. Traditional sorting algorithms use ASCII comparisons to sort these items, which means the end-user sees an unfortunately ordered list that does not consider the numeric values within the strings.

For example, in a sorted list of files, "z100.html" is sorted before "z2.html". But obviously, 2 comes before 100!

Sorting algorithms should sort alphanumeric strings in the order that users would expect, especially as software becomes increasingly used by nontechnical people. Besides, it's the 21st Century; software engineers can do better than this.

# The Solution
I created the Alphanum Algorithm to solve this problem. The Alphanum Algorithm sorts strings containing a mix of letters and numbers. Given strings of mixed characters and numbers, it sorts the numbers in value order, while sorting the non-numbers in ASCII order. The end result is a natural sorting order.

Here's a list of sample filenames to illustrate the difference between sorting with the Alphanum algorithm and traditional ASCII sort. On the left is what you live with on a daily basis. On the right is what you could have, if more developers were motivated to sort lists as people would expect. Which list makes more sense to you? Which would be more comfortable to you as you're using an application?

Traditional	 	
z1.doc
z10.doc
z100.doc
z101.doc
z102.doc
z11.doc
z12.doc
z13.doc
z14.doc
z15.doc
z16.doc
z17.doc
z18.doc
z19.doc
z2.doc
z20.doc
z3.doc
z4.doc
z5.doc
z6.doc
z7.doc
z8.doc
z9.doc
        
Alphanum
z1.doc
z2.doc
z3.doc
z4.doc
z5.doc
z6.doc
z7.doc
z8.doc
z9.doc
z10.doc
z11.doc
z12.doc
z13.doc
z14.doc
z15.doc
z16.doc
z17.doc
z18.doc
z19.doc
z20.doc
z100.doc
z101.doc
z102.doc
        
See http://www.davekoelle.com/alphanum.html for details

# Usage
Sort a list in place with `sortList`, which also returns the same list for chaining:

```dart
import 'package:alphanum_comparator/alphanum_comparator.dart';

final files = ["z10.doc", "Z2.doc", "z1.doc"];

AlphanumComparator.sortList(files);
// ["Z2.doc", "z1.doc", "z10.doc"] (case-sensitive, same as files.sort(AlphanumComparator.compare))

AlphanumComparator.sortList(files, ignoreCase: true);
// ["z1.doc", "Z2.doc", "z10.doc"]
```

Check whether a list is already in ascending alphanum order with `isSorted`, which uses the same rules as `compare` (case-sensitive). An empty or single-element list counts as sorted:

```dart
AlphanumComparator.isSorted(["a1", "a2", "a10"]); // true
AlphanumComparator.isSorted(["a10", "a2"]); // false
```

A `null` list is returned unchanged by `sortList`. The comparators `compare`, `compareIgnoreCase` and `compareNumFirsts` can still be passed directly to `List.sort`.

`compare` accepts an optional `ignoreCase` parameter (default `false`, so existing calls stay case-sensitive):

```dart
AlphanumComparator.compare("File10", "file10"); // != 0 (case-sensitive)
AlphanumComparator.compare("File10", "file10", ignoreCase: true); // 0

files.sort((a, b) => AlphanumComparator.compare(a, b, ignoreCase: true));
```

Leading and trailing whitespace (spaces, tabs, newlines) is ignored by `compare` (and therefore by `compareIgnoreCase` and `sortList`), while whitespace inside the text is kept:

```dart
AlphanumComparator.compare(" z2.doc", "z10.doc"); // < 0
AlphanumComparator.compare("z10.doc ", "z10.doc"); // 0
```

Every method accepts an optional `descending` parameter (default `false`, so existing calls keep the ascending order). It can be combined with `ignoreCase`:

```dart
AlphanumComparator.sortList(["z1.doc", "z10.doc", "z2.doc"], descending: true);
// ["z10.doc", "z2.doc", "z1.doc"]

AlphanumComparator.sortList(["b2", "A10", "a2", "B1"], ignoreCase: true, descending: true);
// ["b2", "B1", "A10", "a2"]

AlphanumComparator.compare("z2.doc", "z10.doc", descending: true); // > 0
files.sort((a, b) => AlphanumComparator.compareIgnoreCase(a, b, descending: true));
```

With `compareNumFirsts`, `descending: true` still keeps the strings starting with a number at the top of the list: only the order inside the numeric group and inside the non-numeric group is reversed.

```dart
final items = ["B1", "1B", "A2", "2A", "C10", "10C"];

items.sort(AlphanumComparator.compareNumFirsts);
// ["1B", "2A", "10C", "A2", "B1", "C10"]

items.sort((a, b) => AlphanumComparator.compareNumFirsts(a, b, descending: true));
// ["10C", "2A", "1B", "C10", "B1", "A2"]
```
