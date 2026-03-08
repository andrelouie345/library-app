import 'package:flutter/foundation.dart';
import '../models/book_model.dart';

/// BookViewModel manages the state and business logic for the book library
/// It extends ChangeNotifier to notify UI widgets when data changes
/// This separates the data management from the presentation layer
class BookViewModel extends ChangeNotifier {
  /// Private list that stores all books in the library
  /// Using private member to enforce encapsulation and only allow access through provided methods
  final List<BookModel> _books = [];

  /// Getter to provide read-only access to the books list
  /// Returns an unmodifiable copy to prevent external modifications
  List<BookModel> get books => List.unmodifiable(_books);

  /// Adds a new book to the library
  /// After adding the book, notifyListeners() is called to update all listening UI widgets
  /// 
  /// Parameters:
  ///   book: The BookModel instance to add to the library
  void addBook(BookModel book) {
    _books.add(book);
    notifyListeners(); // Notify all listeners to rebuild their widgets with the new data
  }

  /// Updates an existing book at the specified index
  /// This method replaces the entire book object at that position with the updated version
  /// Calling notifyListeners() ensures the UI reflects these changes immediately
  /// 
  /// Parameters:
  ///   index: The position of the book in the list to update
  ///   updatedBook: The new BookModel instance with updated information
  void updateBook(int index, BookModel updatedBook) {
    if (index >= 0 && index < _books.length) {
      _books[index] = updatedBook;
      notifyListeners(); // Notify all listeners to refresh the UI with updated data
    }
  }

  /// Removes a book from the library at the given index
  /// After deletion, notifyListeners() alerts all widgets to update their display
  /// 
  /// Parameters:
  ///   index: The position of the book to remove from the list
  void deleteBook(int index) {
    if (index >= 0 && index < _books.length) {
      _books.removeAt(index);
      notifyListeners(); // Notify all listeners to rebuild without the deleted book
    }
  }

  /// Toggles the read status of a book at the specified index
  /// This is a convenience method that flips the isRead flag without needing to recreate the book
  /// 
  /// Parameters:
  ///   index: The position of the book whose read status should be toggled
  void toggleReadStatus(int index) {
    if (index >= 0 && index < _books.length) {
      _books[index].isRead = !_books[index].isRead;
      notifyListeners(); // Notify all listeners of the status change
    }
  }
}
