# Pardon Diary - Note Taking App

A feature-rich note-taking application built with Flutter, featuring local database persistence, real-time updates, and an intuitive staggered grid layout inspired by Google Keep.

## About This Project

I built this note-taking app to demonstrate my understanding of:
- Local database management with Realm
- Reactive programming with Streams
- Complex UI layouts with staggered grids
- CRUD operations
- Search functionality
- State management

This project showcases practical implementation of database operations and modern Flutter development patterns.

## Features

### Core Functionality
- **Create & Edit Notes** - Rich text editing with title and content
- **Color Coding** - 7 color options for organizing notes
- **Real-time Updates** - Stream-based data synchronization
- **Search** - Full-text search across titles and content
- **Delete with Confirmation** - Safe note deletion with alert dialog

### UI/UX Features
- **Staggered Grid Layout** - Pinterest/Google Keep style note display
- **Date Tracking** - Automatic timestamp for each note
- **Floating Action Button** - Quick note creation
- **Dark Theme** - Eye-friendly dark mode interface
- **Color Picker** - Visual color selection at the bottom

## Tech Stack

### Core Technologies
- **Flutter & Dart** - Cross-platform mobile framework
- **Realm Database** - High-performance local database for data persistence
- **Streams** - Reactive data flow for real-time updates

### Key Packages

    dependencies:
      realm: ^latest          # Local database with object persistence
      uuid: ^latest           # Unique ID generation for notes
      intl: ^latest           # Date formatting (yMMMd format)
      flutter_staggered_grid_view: ^latest  # Pinterest-style grid layout

## Architecture & Design Patterns

### Project Structure
```
lib/
├── main.dart                    # App entry point with Realm initialization
├── note_app/
│   ├── note.dart               # Data model with Realm annotations
│   ├── note.realm.dart         # Generated Realm schema
│   ├── note_service.dart       # Business logic & database operations
│   ├── note_list_screen.dart   # Home screen with staggered grid
│   ├── note_editor_screen.dart # Create/Edit note screen
│   ├── note_search.dart        # Search functionality
│   └── colors.dart             # Color palette constants
```

### Key Components

**1. Data Layer (Realm)**
- Model class with `@RealmModel()` annotation
- Generated schema with `part` directive
- Primary key using UUID
- Five properties: id, title, content, created, color

**2. Service Layer**
- CRUD operations encapsulated in `NoteService`
- Stream-based data queries for reactive UI
- Search with case-insensitive matching
- Sorted by creation date (newest first)

**3. UI Layer**
- Staggered grid for visual appeal
- StreamBuilder for real-time updates
- Separate screens for list, editor, and search
- Color picker bottom sheet

## Database Operations

### Realm Implementation

**Query All Notes (Stream)**

    realm.query<Note>('TRUEPREDICATE SORT (created DESC)').changes

**Search Notes**

    realm.query<Note>(r'title CONTAINS[c] $0 || content CONTAINS[c] $0', [text])

**CRUD Operations**
- Create: `realm.add(note)`
- Read: `realm.find<Note>(id)`
- Update: Modify properties inside `realm.write()`
- Delete: `realm.delete(note)`

## Features in Detail

### 1. Staggered Grid Layout
Using `flutter_staggered_grid_view` for dynamic, masonry-style layout:
- 2 columns on portrait
- Quilted pattern for visual variety
- Responsive to different note sizes

### 2. Color Coding System
7 predefined colors for note categorization:
- Amber, Green, Orange, Blue, Red, Purple, Pink
- Visual picker at bottom during editing
- Checkmark on selected color

### 3. Search Functionality
- Real-time search across titles and content
- Case-insensitive matching
- Dedicated search screen with focused input
- Clear button for quick reset

### 4. Date Management
- Automatic timestamp on creation
- Formatted display using `intl` package
- Format: `yMMMd` (e.g., "Jan 15, 2024")

## What I Learned

Building this note-taking app taught me:

### Database Management
- Setting up and configuring Realm database
- Working with Realm schemas and code generation
- Implementing reactive queries with Streams
- Managing database lifecycle

### State Management
- Using StreamBuilder for reactive UI
- Handling real-time database changes
- Managing form state with TextEditingControllers
- Proper widget lifecycle management

### Advanced UI Concepts
- Implementing custom grid layouts
- Creating modal bottom sheets
- Working with focus nodes for keyboard
- Alert dialogs for confirmations

### Best Practices
- Separating business logic (Service layer)
- Using const constructors for performance
- Proper disposal of controllers and resources
- Code organization and file structure

## How to Run

### Prerequisites
- Flutter SDK 3.x
- Dart SDK
- Android Studio / VS Code

### Installation

1. Clone the repository

       git clone [your-repo-url]
       cd pardon-diary

2. Install dependencies

       flutter pub get

3. Generate Realm schema (if modified)

       dart run realm generate

4. Run the app

       flutter run

## Code Highlights

### Realm Model Definition

    @RealmModel()
    class _Note {
      @PrimaryKey()
      late String id;
      late String title;
      late String content;
      late DateTime created;
      late int color;
    }

### Stream-Based Data Fetching

    StreamBuilder(
      stream: noteService.getAllNotes(),
      builder: (context, snapshot) {
        final allNotes = snapshot.data.results.toList();
        return GridView.custom(...);
      }
    )

## Future Enhancements

Features I plan to add:
- [ ] Note categories/tags
- [ ] Pin important notes to top
- [ ] Export notes to PDF/TXT
- [ ] Cloud sync with Firebase
- [ ] Image attachments
- [ ] Rich text formatting
- [ ] Reminder notifications
- [ ] Archive functionality
- [ ] Note sharing

## Challenges Solved

### 1. Realm Schema Generation
Learned to use `part` directive and build runner for automatic code generation.

### 2. Stream Management
Implemented proper stream handling to prevent memory leaks and ensure real-time updates.

### 3. Staggered Layout
Mastered complex grid patterns using `flutter_staggered_grid_view` package.

### 4. Search Implementation
Created efficient case-insensitive search using Realm query language.

## Screenshots

<p align="center">
  <img src="screenshots/empty_state.png" width="200" alt="Empty State" /> <img src="screenshots/note_editor.png" width="200" alt="Note Editor" />
  <img src="screenshots/notes_grid.png" width="200" alt="Notes Grid" /> <img src="screenshots/search_feature.png" width="200" alt="Search" />
</p>

### 1. Empty State
Clean interface when starting fresh - ready to capture your first thought.

### 2. Note Editor with Color Picker
Create and edit notes with rich text input. Choose from 7 vibrant colors to organize your thoughts at the bottom color picker.

### 3. Staggered Grid View
All your notes displayed in a beautiful Pinterest-style staggered grid layout. Each note shows its title and creation date with the selected color theme.

### 4. Smart Search
Full-text search functionality - find any note by searching through titles and content. Results update in real-time as you type.

## Development Notes

- **Database**: Realm provides excellent performance for local data persistence
- **UI Framework**: Material Design 3 with dark theme
- **State**: Primarily using StreamBuilder for reactive updates
- **Navigation**: Standard Navigator with MaterialPageRoute

## Performance Optimizations

- Using const constructors where possible
- Efficient database queries with indexing
- Lazy loading with StreamBuilder
- Proper widget disposal to prevent memory leaks

---

**Built with Flutter** 💙

This project demonstrates practical mobile app development skills including database management, reactive programming, and modern UI design patterns.

**Keywords**: Flutter, Dart, Realm Database, Note Taking App, CRUD Operations, Staggered Grid, Stream Programming, Local Database