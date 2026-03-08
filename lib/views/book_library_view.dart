import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/book_model.dart';
import '../viewmodels/book_viewmodel.dart';

/// BookLibraryView is the main UI screen that displays and manages the book library
/// It provides a user-friendly interface for all CRUD operations on books
class BookLibraryView extends StatelessWidget {
  const BookLibraryView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Book Library'),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: Consumer<BookViewModel>(
        builder: (context, viewModel, child) {
          // Check if the library is empty to display an appropriate message
          if (viewModel.books.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.library_books,
                    size: 80,
                    color: Colors.grey[400],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No books in your library',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap the + button to add your first book',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[600],
                        ),
                  ),
                ],
              ),
            );
          }

          // Display the list of books using ListView.builder for efficient rendering
          return ListView.builder(
            itemCount: viewModel.books.length,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
            itemBuilder: (context, index) {
              final book = viewModel.books[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                elevation: 2,
                child: ListTile(
                  // Visual indicator showing read status with an icon and color
                  leading: GestureDetector(
                    onTap: () => viewModel.toggleReadStatus(index),
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(25),
                        color: book.isRead
                            ? Colors.green[100]
                            : Colors.orange[100],
                      ),
                      child: Center(
                        child: Icon(
                          book.isRead ? Icons.check_circle : Icons.pending,
                          color:
                              book.isRead ? Colors.green[700] : Colors.orange[700],
                          size: 28,
                        ),
                      ),
                    ),
                  ),

                  // Display book title and author information
                  title: Text(
                    book.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          // Apply strikethrough styling for books that have been read
                          decoration: book.isRead
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          color: book.isRead ? Colors.grey : Colors.black,
                        ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(
                        'by ${book.author}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey[700],
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Published: ${book.yearPublished}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                      ),
                    ],
                  ),

                  // Trailing section contains edit and delete action buttons
                  trailing: SizedBox(
                    width: 100,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        // Edit button to modify the selected book's information
                        IconButton(
                          icon: const Icon(Icons.edit),
                          color: Colors.blue,
                          onPressed: () =>
                              _showBookDialog(context, viewModel, index, book),
                          tooltip: 'Edit book',
                        ),

                        // Delete button to remove the book from the library
                        IconButton(
                          icon: const Icon(Icons.delete),
                          color: Colors.red,
                          onPressed: () => _confirmDelete(context, viewModel, index),
                          tooltip: 'Delete book',
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),

      // Floating action button to add new books to the library
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showBookDialog(context, null, -1, null);
        },
        backgroundColor: Colors.deepPurple,
        tooltip: 'Add new book',
        child: const Icon(Icons.add),
      ),
    );
  }

  /// Displays a dialog for adding or editing a book
  /// If index is -1, it's for adding a new book. Otherwise, it's for editing an existing one
  /// 
  /// Parameters:
  ///   context: The build context for this operation
  ///   viewModel: The book view model to perform CRUD operations
  ///   index: The index of the book being edited (-1 for new book)
  ///   book: The book being edited (null when adding a new book)
  void _showBookDialog(
    BuildContext context,
    BookViewModel? viewModel,
    int index,
    BookModel? book,
  ) {
    // Initialize text controllers with existing book data or empty strings for new books
    final titleController =
        TextEditingController(text: book?.title ?? '');
    final authorController =
        TextEditingController(text: book?.author ?? '');
    final yearController = TextEditingController(
        text: book?.yearPublished.toString() ?? '');
    bool isRead = book?.isRead ?? false;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(
                index == -1 ? 'Add New Book' : 'Edit Book',
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Text field for entering or updating the book title
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        labelText: 'Book Title',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Text field for entering or updating the author name
                    TextField(
                      controller: authorController,
                      decoration: const InputDecoration(
                        labelText: 'Author',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Text field for entering or updating the publication year as a number
                    TextField(
                      controller: yearController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Year Published',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Checkbox to mark whether the book has been read or not
                    CheckboxListTile(
                      title: const Text('Marked as Read'),
                      value: isRead,
                      onChanged: (value) {
                        setState(() {
                          isRead = value ?? false;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                // Cancel button to dismiss the dialog without saving changes
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),

                // Save button to commit the book data to the view model
                ElevatedButton(
                  onPressed: () {
                    // Ensure all fields have valid input before proceeding
                    final title = titleController.text.trim();
                    final author = authorController.text.trim();
                    final yearStr = yearController.text.trim();

                    if (title.isEmpty ||
                        author.isEmpty ||
                        yearStr.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please fill in all fields'),
                        ),
                      );
                      return;
                    }

                    // Parse the year as an integer
                    final year = int.tryParse(yearStr);
                    if (year == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter a valid year'),
                        ),
                      );
                      return;
                    }

                    // Create the book object with the entered data
                    final newBook = BookModel(
                      title: title,
                      author: author,
                      yearPublished: year,
                      isRead: isRead,
                    );

                    // Get the view model from the context and perform the appropriate operation
                    final vm = Provider.of<BookViewModel>(context, listen: false);

                    if (index == -1) {
                      // Add new book to the library
                      vm.addBook(newBook);
                    } else {
                      // Update the existing book at the specified index
                      vm.updateBook(index, newBook);
                    }

                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                  ),
                  child: Text(index == -1 ? 'Add' : 'Update'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  /// Shows a confirmation dialog before deleting a book
  /// This prevents accidental data loss when removing books from the library
  /// 
  /// Parameters:
  ///   context: The build context for showing the dialog
  ///   viewModel: The view model to perform the delete operation
  ///   index: The index of the book to delete
  void _confirmDelete(
    BuildContext context,
    BookViewModel viewModel,
    int index,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Delete Book'),
          content: const Text(
            'Are you sure you want to delete this book from your library?',
          ),
          actions: [
            // Cancel button to keep the book
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),

            // Confirm delete button to remove the book permanently
            ElevatedButton(
              onPressed: () {
                viewModel.deleteBook(index);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }
}
