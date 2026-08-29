Zouri is a cross-platform Flutter application designed to support commercial sales operations. It allows sales representatives to authenticate, manage client information, browse a product catalogue, create and track orders, monitor customer debts and financial status, and handle customer complaints.
The app connects to an internal web service to retrieve and manage business data. It also includes shopping-cart functionality, local data storage, network-connectivity checks, Portuguese and English language support, and targets Android, iOS, Windows, macOS, Linux, and the web.


## Running the App

### Requirements

- [Flutter SDK](https://docs.flutter.dev/get-started/install)
- VS Code with the Flutter and Dart extensions, or Android Studio
- A Windows computer, Android emulator, or physical Android device

### Start the project

1. Clone the repository:

   git clone https://github.com/andresimoes30/zouri-appscomerciais.git
   
   cd zouri-appscomerciais

3. Check that Flutter is installed correctly:

   flutter doctor

4. Download the project dependencies:

   flutter pub get

5. List the available devices:

   flutter devices

6. Run the application:

   flutter run -d windows
   
   or
   
   flutter run -d chrome
   

