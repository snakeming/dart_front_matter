# dart_front_matter

A Dart package for parsing YAML front matter from strings. This package is commonly used for processing markdown files with YAML metadata, such as those used in static site generators like Jekyll, Hugo, and others.

## Features

- ✅ Parse YAML front matter from strings
- ✅ Support for custom delimiters (default: `---`)
- ✅ **Convenient access methods for common front matter fields**
- ✅ Handles complex YAML structures (lists, maps, nested objects)
- ✅ Graceful handling of content without front matter
- ✅ Comprehensive error handling for invalid YAML
- ✅ Support for custom fields with array-style access
- ✅ Lightweight with minimal dependencies

## Installation

Add this package to your `pubspec.yaml`:

```yaml
dependencies:
  dart_front_matter: ^0.0.1
```

Then run:

```bash
dart pub get
```

## Usage

### Basic Example with Convenience Methods

```dart
import 'package:dart_front_matter/dart_front_matter.dart';

void main() {
  const content = '''---
title: My Blog Post
description: A comprehensive guide
author: John Doe
date: 2023-01-01
slug: my-blog-post
tags:
  - dart
  - programming
categories:
  - tutorial
published: true
draft: false
---
# Welcome to My Blog

This is the content of my blog post.
''';

  final result = parse(content);

  // Use convenient getter methods for common fields
  print('Title: ${result.title}');                    // Title: My Blog Post
  print('Description: ${result.description}');        // Description: A comprehensive guide
  print('Author: ${result.author}');                  // Author: John Doe
  print('Slug: ${result.slug}');                      // Slug: my-blog-post
  print('Date: ${result.date}');                      // Date: 2023-01-01
  print('DateTime: ${result.dateTime}');              // DateTime: 2023-01-01 00:00:00.000
  print('Tags: ${result.tags}');                      // Tags: [dart, programming]
  print('Categories: ${result.categories}');          // Categories: [tutorial]
  print('Published: ${result.published}');            // Published: true
  print('Draft: ${result.draft}');                    // Draft: false
  print('Content: ${result.content}');                // Content: # Welcome to My Blog...

  // Direct data access (legacy support)
  print('Title (direct): ${result.data['title']}');   // Title (direct): My Blog Post
  
  // Array-style access for custom fields
  print('Custom field: ${result['custom_field']}');   // Custom field: null
  
  // Set custom fields
  result['custom_field'] = 'custom value';
  print('Custom field: ${result['custom_field']}');   // Custom field: custom value
}
```

### Custom Delimiter

```dart
const content = '''+++
title: Custom Delimiter
type: page
+++
Content goes here.
''';

final result = parse(content, delimiter: '+++');
print('Title: ${result.data['title']}'); // Title: Custom Delimiter
```

### String-based Tags and Categories

The package intelligently handles both array and string formats for tags and categories:

```dart
// Array format (recommended)
const arrayContent = '''---
title: Array Tags
tags:
  - web
  - frontend
categories:
  - tutorial
---
Content here.
''';

// String format (comma-separated)
const stringContent = '''---
title: String Tags
tags: web, frontend, javascript
categories: tutorial, beginner
---
Content here.
''';

final arrayResult = parse(arrayContent);
final stringResult = parse(stringContent);

print(arrayResult.tags);    // [web, frontend]
print(stringResult.tags);   // [web, frontend, javascript]
```

## Convenience Methods

The `FrontMatterDocument` class provides convenient getter methods for common front matter fields:

### Content Fields
- `title` - Returns the title as a string
- `description` - Returns the description as a string  
- `slug` - Returns the URL slug as a string
- `author` - Returns the author as a string

### Date/Time Fields
- `date` - Returns the raw date value (any type)
- `dateTime` - Returns the date parsed as a `DateTime` object (null if parsing fails)

### Taxonomy Fields
- `tags` - Returns tags as a `List<String>` (handles both array and comma-separated string formats)
- `category` - Returns a single category as a string
- `categories` - Returns categories as a `List<String>` (handles both array and comma-separated string formats)

### Status Fields
- `published` - Returns publication status as a boolean (defaults to `true`)
- `draft` - Returns draft status as a boolean (defaults to `false`)

### Utility Methods
- `containsKey(String key)` - Check if a field exists
- `keys` - Get all available field names
- `isEmpty` / `isNotEmpty` - Check if front matter exists
- `[key]` / `[key] = value` - Array-style access for custom fields

All convenience methods handle missing values gracefully, returning appropriate defaults (`null`, empty lists, or sensible boolean defaults).

### Handling Content Without Front Matter

```dart
const content = '''# Just a regular document

This document has no front matter.
''';

final result = parse(content);
print('Has front matter: ${result.isNotEmpty}');      // Has front matter: false
print('Content is null: ${result.content == null}');  // Content is null: true
print('Original: ${result.value}');                   // Returns original content
```

### Error Handling

```dart
const invalidContent = '''---
title: Invalid YAML
invalid: [unclosed array
---
Content here.
''';

try {
  parse(invalidContent);
} catch (e) {
  print('Error: $e'); // Error: FrontMatterException: Front matter is not valid YAML.
}
```

## API Reference

### Functions

#### `parse(String text, {String delimiter = '---'})`

Extracts and parses YAML front matter from a string.

**Parameters:**
- `text` (String): The input string containing front matter and content
- `delimiter` (String, optional): The delimiter used to separate front matter (default: `---`)

**Returns:** `FrontMatterDocument`

**Throws:** `FrontMatterException` if the front matter contains invalid YAML

### Classes

#### `FrontMatterDocument`

Represents a document with parsed front matter and content.

**Properties:**
- `value` (String): The original input string
- `data` (YamlMap): The parsed YAML front matter as a map (read-only)
- `content` (String?): The content portion after the front matter (null if no front matter found)
- `title`, `description`, `slug`, `author` (String?): Common front matter fields
- `date` (dynamic): Raw date value
- `dateTime` (DateTime?): Parsed date as DateTime
- `tags`, `categories` (List<String>): Taxonomy fields as string lists
- `published`, `draft` (bool): Status fields with sensible defaults

#### `FrontMatterException`

Exception thrown when there are errors parsing the front matter.

**Properties:**
- `message` (String): The error message

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

TODO: Put a short description of the package here that helps potential users
know whether this package might be useful for them.

## Features

TODO: List what your package can do. Maybe include images, gifs, or videos.

## Getting started

TODO: List prerequisites and provide or point to information on how to
start using the package.

## Usage

TODO: Include short and useful examples for package users. Add longer examples
to `/example` folder.

```dart
const like = 'sample';
```

## Additional information

TODO: Tell users more about the package: where to find more information, how to
contribute to the package, how to file issues, what response they can expect
from the package authors, and more.
