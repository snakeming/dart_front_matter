import 'package:yaml/yaml.dart';
import 'front_matter_document.dart';
import 'front_matter_exception.dart';

/// Extracts and parses YAML front matter from a [String].
///
/// Returns a [FrontMatterDocument] comprising the parsed YAML front matter
/// `data` [YamlMap], and the remaining `content` [String].
///
/// Throws a [FrontMatterException] if front matter contains invalid YAML.
FrontMatterDocument parse(String text, {String delimiter = '---'}) {
  var doc = FrontMatterDocument(text);

  // Remove any leading whitespace.
  var value = text.trimLeft();

  // If there's no starting delimiter, there's no front matter.
  if (!value.startsWith(delimiter)) {
    return doc;
  }

  // Get the index of the closing delimiter.
  final closeIndex = value.indexOf('\n$delimiter');

  // If no closing delimiter found, treat as no front matter
  if (closeIndex == -1) {
    return doc;
  }

  // Get the raw front matter block between the opening and closing delimiters.
  var frontMatter = value.substring(delimiter.length, closeIndex);

  try {
    // Parse the front matter as YAML.
    if (frontMatter.trim().isNotEmpty) {
      doc.data = loadYaml(frontMatter) as YamlMap? ?? YamlMap();
    }
    // The content begins after the closing delimiter index.
    doc.content = value.substring(closeIndex + (delimiter.length + 1)).trimLeft();
  } catch (e) {
    throw FrontMatterException(invalidYamlError);
  }

  return doc;
}