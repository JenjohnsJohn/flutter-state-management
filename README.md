# flutter-state-management

Comparing local state with a shared ValueNotifier cart.

**Developer preview · MIT**

Add an item before revealing its price. Visibility belongs to the screen. The item count drives independent listeners. Observe the rebuilds while adding another item.

Use stable Flutter. In a separate directory run `flutter create --project-name flutter_state_management demo`. Replace the generated lib, test and pubspec.yaml with this project’s versions, then run `flutter run` from demo.

## Check locally

```sh
flutter pub get
flutter analyze lib test
flutter test
```

See [next steps](ROADMAP.md) and [contribution guidance](CONTRIBUTING.md).
