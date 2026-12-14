# Flutter Burger Menu and Chat Prototype

This Flutter prototype demonstrates in-app navigation with a burger menu drawer and a floating support chat that remains available across all pages.

## Features

- Five-page burger menu navigation: Home, Profile, About, Settings, and FAQ
- Highlighting for the currently selected section
- Floating chat button in the lower-right corner
- Anchored chat pop-up with message history, text input, sending, and closing
- Simple local bot replies based on message keywords
- Dark Mode, chat notification, and sound-effect settings
- Chat state and settings preserved while switching pages
- Responsive chat window size for small and large screens

## Application Structure

| File | Responsibility |
| --- | --- |
| `lib/main.dart` | Defines `MyApp` and `MainShell`, app-wide theme state, page selection, chat state, and local bot replies |
| `lib/models/nav_item.dart` | Defines `NavSection` labels and selected/unselected icons |
| `lib/widgets/burger_menu_drawer.dart` | Builds the left navigation drawer and closes it before navigation |
| `lib/widgets/chat_popup.dart` | Builds chat messages, input handling, scrolling, and message bubbles |
| `lib/pages/home_page.dart` | Landing page with drawer/chat actions and quick-navigation cards |
| `lib/pages/profile_page.dart` | Displays sample profile and account information |
| `lib/pages/about_page.dart` | Explains the prototype structure and version |
| `lib/pages/settings_page.dart` | Provides theme and preference switches |
| `lib/pages/faq_page.dart` | Displays expandable FAQ items |
| `test/widget_test.dart` | Contains the widget test suite |

## How Navigation Works

1. `NavSection` defines the five supported destinations and their icons.
2. `MainShell` stores `_selectedSection`, beginning with `NavSection.home`.
3. The AppBar menu opens `BurgerMenuDrawer` through the Scaffold drawer.
4. The drawer marks the selected destination with `selected: true` and a selected icon and tile color.
5. When a destination is tapped, the drawer closes with `Navigator.of(context).pop()` and calls `onSelectSection(section)`.
6. `_selectSection()` updates `_selectedSection` with `setState()`.
7. `_buildActivePage()` switches over `NavSection` and creates the matching page.
8. The AppBar title and drawer highlight update to match the active section.

Because navigation only changes `_selectedSection`, the current chat state and settings remain alive in `MainShell`.

The Home page also allows direct navigation by tapping a quick-navigation card or opening the drawer/chat from its buttons.

## How the Chat Works

### Opening and closing

`MainShell` stores a `_isChatOpen` boolean.

- `_toggleChat()` opens or closes the chat.
- `_openChat()` opens the chat when it is closed and is used by Home page actions.
- The lower-right `FloatingActionButton` calls `_toggleChat()`.
- The popup header close button also calls `_toggleChat()`.
- The FAB icon switches between `Icons.chat_bubble_outline` and `Icons.close`.

### State and message history

A `List<ChatMessage>` is stored in `_MainShellState`, outside the popup widget:

```dart
final List<ChatMessage> _messages = [
  ChatMessage(
    text: 'Hi! Tap the burger menu to browse pages, or ask a question here.',
    isUser: false,
  ),
];
```

This location is important: `ChatPopupWindow` is only a presentation widget. It receives messages and callbacks, but it does not own the application-wide chat history. Because `_messages` belongs to `MainShell`, messages remain available while navigating between pages or closing and reopening the chat.

### Sending a message

1. The user types text into `TextEditingController` in `ChatPopupWindow`.
2. `_handleSend()` removes surrounding whitespace and ignores blank messages.
3. `onSendMessage(trimmedText)` calls `_sendMessage()` in `MainShell`.
4. `_sendMessage()` adds a user message and a bot reply to `_messages`.
5. `setState()` rebuilds `MainShell` and updates the popup's message list.
6. `TextEditingController.clear()` clears the input field.
7. `_ChatPopupWindowState.didUpdateWidget()` detects a message-count change and scrolls to the newest message.

The text field also sends when the keyboard Enter/Send action is used.

## How Bot Replies Work

Replies are generated locally by `_buildReply()` in `lib/main.dart`. No network call or external AI service is used.

The input is converted to lowercase, and keywords are checked in this order:

| User input contains | Bot reply |
| --- | --- |
| `menu` or `nav` | Explains that the burger menu switches among the five sections |
| `help` or `faq` | Directs the user to the FAQ section |
| Any other text | Returns a thank-you reply and identifies the currently active page |

Example:

```text
User: Where is the menu?
Bot: You can switch between Home, Profile, About, Settings, and FAQ
     from the top-left burger menu.

User: Hello
Bot: Thanks for your message: "Hello". You are currently on the Home page.
```

The active-section label is obtained from `_selectedSection.label`, so fallback replies correctly name the page the user is viewing.

## Adding a Real Chat Bot or API

To replace the local simulator:

1. Replace `_buildReply()` or add an async service method to `MainShell`.
2. Add the user message immediately with `setState()`.
3. Display a loading or typing indicator if the reply is not immediate.
4. Await the API response in an `async` method.
5. Add the response as `ChatMessage(text: reply, isUser: false)`.
6. Handle errors and timeouts with a helpful fallback message.
7. Store API credentials securely and never place secrets in Dart source code.

For a provider or backend integration, keep networking in a repository/service class rather than inside the widget. Send chat history as needed by the provider or API.

## Chat Window Layout

`LayoutBuilder` supplies the available screen constraints to `MainShell`.

- Maximum chat width is `340` pixels or the available width minus `32` pixels.
- Minimum chat width is `220` pixels.
- Maximum chat height is `400` pixels or the available height minus `104` pixels.
- Minimum chat height is `160` pixels.
- The popup is positioned `16` pixels from the right and `88` pixels above the bottom.

The popup uses a `Column` with an Expanded scrollable message area and a bottom input row. User messages align right and bot messages align left.

## Settings

The Settings page provides three switches:

- **Dark Mode** updates `_isDarkMode` in `MyApp` and changes `ThemeMode`.
- **Chat Notifications** updates `_notificationsEnabled` in `MainShell`.
- **Sound Effects** updates `_soundEnabled` in `MainShell`.

The notification and sound values are currently prototype states and do not yet generate alerts or play audio. Dark Mode is connected to the application theme.

## Testing

The widget test suite in `test/widget_test.dart` verifies:

1. Burger-menu navigation across all five sections
2. Opening and closing the chat, sending a message, and receiving a local reply
3. Keeping the chat open and preserving message history across page switches

Run the checks from the `myapp` directory:

```powershell
flutter analyze
flutter test
```

## Running the App

From the `myapp` directory:

```powershell
flutter pub get
flutter run
```

## Design Summary

The app uses a small state ownership model:

- `MyApp` owns app-wide theme state.
- `MainShell` owns the active section and chat data.
- `BurgerMenuDrawer` and `ChatPopupWindow` are reusable presentation widgets.
- Page widgets receive navigation or settings callbacks instead of owning navigation state.

This separation keeps navigation, theme behavior, chat state, and individual page UI maintainable as the prototype grows.
