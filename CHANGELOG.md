## 0.0.1

* Initial release of dart_front_matter package
* Parse YAML front matter from strings with customizable delimiters
* **Convenient access methods for common front matter fields:**
  * `title`, `description`, `slug`, `author` - content fields
  * `date`, `dateTime` - date/time fields with automatic parsing
  * `tags`, `categories` - taxonomy fields supporting both array and string formats
  * `published`, `draft` - status fields with sensible defaults
* Support for complex YAML structures (lists, maps, nested objects)
* Array-style access for custom fields with `[]` operators
* Comprehensive error handling for invalid YAML
* Graceful handling of content without front matter
* Utility methods: `containsKey()`, `keys`, `isEmpty`, `isNotEmpty`
* Includes complete test suite with 19 passing tests
* Full documentation and working examples
