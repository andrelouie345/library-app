/// BookModel represents a single book in the library
/// This model encapsulates all the data attributes that define a book
class BookModel {
  /// The title of the book
  final String title;

  /// The name of the author who wrote the book
  final String author;

  /// The year the book was published
  final int yearPublished;

  /// Flag indicating whether the user has actually read this book or not
  bool isRead;

  /// Constructor to initialize a new book with its details
  /// All parameters are required to create a valid book record
  BookModel({
    required this.title,
    required this.author,
    required this.yearPublished,
    this.isRead = false,
  });

  /// Creates a copy of this book with the ability to update specific fields
  /// This is useful when editing an existing book to preserve unchanged fields
  BookModel copyWith({
    String? title,
    String? author,
    int? yearPublished,
    bool? isRead,
  }) {
    return BookModel(
      title: title ?? this.title,
      author: author ?? this.author,
      yearPublished: yearPublished ?? this.yearPublished,
      isRead: isRead ?? this.isRead,
    );
  }
}
