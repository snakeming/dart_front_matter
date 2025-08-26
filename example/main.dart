import 'package:dart_front_matter/dart_front_matter.dart';

void main() {
  // Example 1: Basic front matter parsing with convenience methods
  const markdownWithFrontMatter = '''---
title: My Blog Post
description: A comprehensive guide to front matter parsing
author: John Doe
date: 2023-01-01
slug: my-blog-post
tags:
  - dart
  - programming
  - tutorial
categories:
  - development
  - coding
published: true
draft: false
---
# Welcome to My Blog

This is the content of my blog post. The front matter above contains
metadata about this post.

## Features

- Easy to use
- Supports complex YAML structures
- Handles edge cases gracefully
''';

  final result = parse(markdownWithFrontMatter);

  // Using convenience methods
  print('=== Convenience Methods ===');
  print('Title: ${result.title}');
  print('Description: ${result.description}');
  print('Author: ${result.author}');
  print('Slug: ${result.slug}');
  print('Date: ${result.date}');
  print('Date as DateTime: ${result.dateTime}');
  print('Tags: ${result.tags}');
  print('Categories: ${result.categories}');
  print('Published: ${result.published}');
  print('Draft: ${result.draft}');
  print('Has content: ${result.content != null}');

  // Direct data access (old way still works)
  print('\n=== Direct Data Access ===');
  print('Title (direct): ${result.data['title']}');
  print('Published (direct): ${result.data['published']}');
  
  // Array-style access
  print('\n=== Array-style Access ===');
  print('Title (array): ${result['title']}');
  print('Custom field: ${result['custom_field'] ?? 'Not found'}');

  // Example 2: String-based tags and categories
  const stringTagsContent = '''---
title: String Tags Example
tags: web, frontend, javascript
categories: tutorial, beginner
published: true
---
Content with string-based tags.''';

  final stringResult = parse(stringTagsContent);
  print('\n=== String Tags Example ===');
  print('Tags: ${stringResult.tags}');
  print('Categories: ${stringResult.categories}');

  // Example 3: Minimal front matter
  const minimalContent = '''---
title: Minimal Example
---
Just a title, everything else uses defaults.''';

  final minimalResult = parse(minimalContent);
  print('\n=== Minimal Example ===');
  print('Title: ${minimalResult.title}');
  print('Description: ${minimalResult.description ?? 'No description'}');
  print('Published (default): ${minimalResult.published}');
  print('Draft (default): ${minimalResult.draft}');
  print('Tags (empty): ${minimalResult.tags}');

  // Example 4: Custom delimiter with convenience methods
  const customDelimiterContent = '''+++
title: Custom Delimiter Example
author: Jane Smith
date: 2023-12-01T10:30:00Z
type: page
+++
This uses a custom delimiter instead of the default ---.
''';

  final customResult = parse(customDelimiterContent, delimiter: '+++');
  print('\n=== Custom Delimiter Example ===');
  print('Title: ${customResult.title}');
  print('Author: ${customResult.author}');
  print('DateTime: ${customResult.dateTime}');
  print('Custom field "type": ${customResult['type']}');

  // Example 5: Document properties and methods
  print('\n=== Document Properties ===');
  print('Has front matter: ${result.isNotEmpty}');
  print('Front matter keys: ${result.keys.toList()}');
  print('Contains "title": ${result.containsKey('title')}');
  print('Contains "missing": ${result.containsKey('missing')}');

  // Example 6: Error handling (same as before)
  const invalidYaml = '''---
title: Invalid YAML
invalid: [unclosed array
---
Content here.
''';

  try {
    parse(invalidYaml);
  } catch (e) {
    print('\n=== Error Handling ===');
    print('Caught exception: $e');
  }
}
