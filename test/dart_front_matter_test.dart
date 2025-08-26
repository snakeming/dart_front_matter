import 'package:test/test.dart';
import 'package:dart_front_matter/dart_front_matter.dart';

void main() {
  group('FrontMatterParser', () {
    test('parses front matter with default delimiter', () {
      const text = '''---
title: Hello World
author: John Doe
date: 2023-01-01
---
# This is the content

Some markdown content here.''';

      final result = parse(text);

      expect(result.data['title'], equals('Hello World'));
      expect(result.data['author'], equals('John Doe'));
      expect(result.data['date'], equals('2023-01-01'));
      expect(result.content, equals('# This is the content\n\nSome markdown content here.'));
    });

    test('parses front matter with custom delimiter', () {
      const text = '''+++
title: Custom Delimiter
type: post
+++
Content goes here.''';

      final result = parse(text, delimiter: '+++');

      expect(result.data['title'], equals('Custom Delimiter'));
      expect(result.data['type'], equals('post'));
      expect(result.content, equals('Content goes here.'));
    });

    test('handles text without front matter', () {
      const text = '''# Just a regular markdown file

No front matter here.''';

      final result = parse(text);

      expect(result.data.isEmpty, isTrue);
      expect(result.content, isNull);
      expect(result.value, equals(text));
    });

    test('handles empty front matter', () {
      const text = '''---
---
Just content here.''';

      final result = parse(text);

      expect(result.data.isEmpty, isTrue);
      expect(result.content, equals('Just content here.'));
    });

    test('handles text with only opening delimiter', () {
      const text = '''---
title: Incomplete
No closing delimiter here.''';

      final result = parse(text);

      expect(result.data.isEmpty, isTrue);
      expect(result.content, isNull);
      expect(result.value, equals(text));
    });

    test('throws exception for invalid YAML', () {
      const text = '''---
title: Invalid YAML
invalid: [unclosed array
---
Content here.''';

      expect(() => parse(text), throwsA(isA<FrontMatterException>()));
    });

    test('handles complex YAML structures', () {
      const text = '''---
title: Complex Example
tags:
  - dart
  - programming
  - yaml
metadata:
  created: 2023-01-01
  updated: 2023-01-15
  published: true
---
# Complex Document

This document has complex front matter.''';

      final result = parse(text);

      expect(result.data['title'], equals('Complex Example'));
      expect(result.data['tags'], isA<List>());
      expect(result.data['tags'].length, equals(3));
      expect(result.data['tags'][0], equals('dart'));
      expect(result.data['metadata'], isA<Map>());
      expect(result.data['metadata']['published'], equals(true));
    });

    test('handles leading whitespace', () {
      const text = '''   ---
title: With Whitespace
---
Content after whitespace.''';

      final result = parse(text);

      expect(result.data['title'], equals('With Whitespace'));
      expect(result.content, equals('Content after whitespace.'));
    });
  });

  group('FrontMatterDocument', () {
    test('toString returns original value', () {
      const originalText = 'Original content';
      final doc = FrontMatterDocument(originalText);

      expect(doc.toString(), equals(originalText));
    });

    test('initializes with empty data and null content', () {
      final doc = FrontMatterDocument('test');

      expect(doc.data.isEmpty, isTrue);
      expect(doc.content, isNull);
    });

    test('provides convenient access to common front matter fields', () {
      const text = '''---
title: Test Post
description: A test description
slug: test-post
author: Jane Doe
date: 2023-12-01
tags:
  - test
  - dart
categories:
  - programming
  - tutorial
published: true
draft: false
custom_field: custom_value
---
Content here.''';

      final result = parse(text);

      expect(result.title, equals('Test Post'));
      expect(result.description, equals('A test description'));
      expect(result.slug, equals('test-post'));
      expect(result.author, equals('Jane Doe'));
      expect(result.date, equals('2023-12-01'));
      expect(result.dateTime, equals(DateTime.parse('2023-12-01')));
      expect(result.tags, equals(['test', 'dart']));
      expect(result.categories, equals(['programming', 'tutorial']));
      expect(result.published, isTrue);
      expect(result.draft, isFalse);
      expect(result['custom_field'], equals('custom_value'));
    });

    test('handles missing fields gracefully', () {
      const text = '''---
title: Minimal Post
---
Content here.''';

      final result = parse(text);

      expect(result.title, equals('Minimal Post'));
      expect(result.description, isNull);
      expect(result.slug, isNull);
      expect(result.author, isNull);
      expect(result.date, isNull);
      expect(result.dateTime, isNull);
      expect(result.tags, isEmpty);
      expect(result.categories, isEmpty);
      expect(result.published, isTrue); // Default to true
      expect(result.draft, isFalse); // Default to false
    });

    test('handles string tags and categories', () {
      const text = '''---
title: String Tags Test
tags: tag1, tag2, tag3
categories: cat1, cat2
---
Content here.''';

      final result = parse(text);

      expect(result.tags, equals(['tag1', 'tag2', 'tag3']));
      expect(result.categories, equals(['cat1', 'cat2']));
    });

    test('handles boolean values as strings', () {
      const text = '''---
title: Boolean Test
published: "false"
draft: "true"
---
Content here.''';

      final result = parse(text);

      expect(result.published, isFalse);
      expect(result.draft, isTrue);
    });

    test('handles invalid date formats', () {
      const text = '''---
title: Invalid Date Test
date: not-a-date
---
Content here.''';

      final result = parse(text);

      expect(result.date, equals('not-a-date'));
      expect(result.dateTime, isNull);
    });

    test('supports array access and manipulation', () {
      final doc = FrontMatterDocument('test');
      doc['custom'] = 'value';

      expect(doc['custom'], equals('value'));
      expect(doc.containsKey('custom'), isTrue);
      expect(doc.containsKey('missing'), isFalse);
      expect(doc.keys, contains('custom'));
      expect(doc.isNotEmpty, isTrue);
    });

    test('handles DateTime objects directly', () {
      const text = '''---
title: DateTime Test
---
Content here.''';
      
      final result = parse(text);
      final now = DateTime.now();
      
      // Set a custom date field
      result['date'] = now;

      expect(result.dateTime, equals(now));
      expect(result['date'], equals(now));
    });
  });

  group('FrontMatterException', () {
    test('has correct message and toString', () {
      const message = 'Test error message';
      final exception = FrontMatterException(message);

      expect(exception.message, equals(message));
      expect(exception.toString(), equals('FrontMatterException: $message'));
    });

    test('constant error messages are defined', () {
      expect(fileNotFoundError, equals('File not found'));
      expect(fileTypeError, equals('File type is not supported'));
      expect(invalidYamlError, equals('Front matter is not valid YAML.'));
    });
  });
}
