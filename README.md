# SirNaet portfolio (Flutter web)

## Run
    flutter create . --platforms web   # once, generates the web/ folder
    flutter pub get
    flutter run -d chrome

## Edit
All text, projects and links are in `lib/content.dart`.

## Build and deploy
    flutter build web --release
The site is written to `build/web`; host it on any static host.
For GitHub Pages at `user.github.io/REPO/`, add `--base-href /REPO/`.
