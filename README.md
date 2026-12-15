# Islami

Flutter study project based on [Route C21, feature/home](https://github.com/john-safwat/islami-c21-online/tree/320fffe9abc2e3f88d70e4bbcc194e05b01a51af). The changes in this package were prepared with AI assistance for review and hands-on practice.

## Run on Android

Use Flutter 3.50.3, a JDK 21 installation and an Android device or emulator.

```sh
flutter pub get
flutter test
flutter run
```

On first launch, move through five pages by swiping or tapping **Next**. **Finish** saves the preference and opens the original home screen. Select **Sebha**. The question mark reopens the tour without resetting the count.

Each tap moves the beads by one thirty-third of a turn. Tap 33 is the last count of the first phrase. Tap 34 displays the next phrase with a count of 1. Switching tabs keeps the count for this visit. The app does not store it across restarts. The Radio and Time tabs are unchanged placeholders in the course project.

## Credits

The starting project, texts and navigation are from John Safwat’s Route C21 repository. The four illustrations are from the [course assets](https://drive.google.com/drive/folders/118acHzejJXWgfvfXqSvRo8wlSVFdcoUi?usp=sharing). The calligraphy and the two bead images are from [Quranic Flutter App](https://github.com/fatmanagaa/Quranic-Flutter-App/tree/b309c56ef850428f01bacdd12723af9cd6f82aaa), as in the earlier Islami project.
