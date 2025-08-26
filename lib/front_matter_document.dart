import 'package:yaml/yaml.dart';

/// Document containing the original `value`, front matter `data` and `content`.
class FrontMatterDocument {
  /// The initial [value] to be parsed.
  String value;

  /// The parsed [content] from the [value].
  String? content;

  /// The parsed YAML front matter as a [YamlMap].
  YamlMap _yamlData = YamlMap();
  
  /// Internal map for custom data that can be modified
  final Map<String, dynamic> _customData = <String, dynamic>{};

  /// Gets the YAML data (read-only)
  YamlMap get data => _yamlData;

  /// Sets the YAML data (used internally by parser)
  set data(YamlMap yamlData) {
    _yamlData = yamlData;
  }

  FrontMatterDocument(this.value);

  /// Returns the title from front matter.
  String? get title => this['title']?.toString();

  /// Returns the description from front matter.
  String? get description => this['description']?.toString();

  /// Returns the slug from front matter.
  String? get slug => this['slug']?.toString();

  /// Returns the date from front matter.
  /// Can be a String, DateTime, or any other type depending on the YAML.
  dynamic get date => this['date'];

  /// Returns the date as a DateTime if possible, null otherwise.
  DateTime? get dateTime {
    final dateValue = this['date'];
    if (dateValue == null) return null;
    
    if (dateValue is DateTime) return dateValue;
    if (dateValue is String) {
      try {
        return DateTime.parse(dateValue);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  /// Returns the tags from front matter as a list of strings.
  List<String> get tags {
    final tagsValue = this['tags'];
    if (tagsValue == null) return [];
    
    if (tagsValue is List) {
      return tagsValue.map((tag) => tag.toString()).toList();
    }
    if (tagsValue is String) {
      // Handle comma-separated tags
      return tagsValue.split(',').map((tag) => tag.trim()).toList();
    }
    return [];
  }

  /// Returns the author from front matter.
  String? get author => this['author']?.toString();

  /// Returns the category from front matter.
  String? get category => this['category']?.toString();

  /// Returns the categories from front matter as a list of strings.
  List<String> get categories {
    final categoriesValue = this['categories'];
    if (categoriesValue == null) return [];
    
    if (categoriesValue is List) {
      return categoriesValue.map((cat) => cat.toString()).toList();
    }
    if (categoriesValue is String) {
      // Handle comma-separated categories
      return categoriesValue.split(',').map((cat) => cat.trim()).toList();
    }
    return [];
  }

  /// Returns the published status from front matter.
  bool get published {
    final publishedValue = this['published'];
    if (publishedValue == null) return true; // Default to published
    
    if (publishedValue is bool) return publishedValue;
    if (publishedValue is String) {
      return publishedValue.toLowerCase() == 'true';
    }
    return true;
  }

  /// Returns the draft status from front matter.
  bool get draft {
    final draftValue = this['draft'];
    if (draftValue == null) return false; // Default to not draft
    
    if (draftValue is bool) return draftValue;
    if (draftValue is String) {
      return draftValue.toLowerCase() == 'true';
    }
    return false;
  }

  /// Returns a custom field value from front matter.
  dynamic operator [](String key) {
    // Check custom data first, then YAML data
    return _customData.containsKey(key) ? _customData[key] : _yamlData[key];
  }

  /// Sets a custom field value in custom data.
  void operator []=(String key, dynamic value) {
    _customData[key] = value;
  }

  /// Returns true if the front matter contains the specified key.
  bool containsKey(String key) => _customData.containsKey(key) || _yamlData.containsKey(key);

  /// Returns all keys in the front matter (both YAML and custom).
  Iterable<String> get keys {
    final allKeys = <String>{};
    allKeys.addAll(_yamlData.keys.cast<String>());
    allKeys.addAll(_customData.keys);
    return allKeys;
  }

  /// Returns true if the front matter is empty.
  bool get isEmpty => _yamlData.isEmpty && _customData.isEmpty;

  /// Returns true if the front matter is not empty.
  bool get isNotEmpty => _yamlData.isNotEmpty || _customData.isNotEmpty;

  /// Returns the initial [value].
  @override
  String toString() => value;
}
