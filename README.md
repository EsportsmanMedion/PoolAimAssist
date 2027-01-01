# Pool Aim Assist (Android)

Kotlin sample project for Android 8.0+ with a MediaProjection capture service, a non-interactive overlay, OpenCV-based table/ball/aim detection, and a five-point calibration screen.

## Toolchain

- Android Studio with Android SDK Platform 34 and Build Tools 34.x
- JDK 17
- Gradle 8.2
- Android Gradle Plugin 8.2.2 / Kotlin 1.9.22

OpenCV 4.9.0 is published on Maven Central as `org.opencv:opencv:4.9.0` (the published artifact is named `opencv`, not `opencv-android`). The Android AAR includes native libraries.

## Build locally

1. Open the `PoolAimAssist` folder in Android Studio.
2. Install Android SDK 34 if Android Studio asks.
3. Sync Gradle, then select **Build > Build Bundle(s) / APK(s) > Build APK(s)**.
4. Or from a terminal with Gradle 8.2 available:

   ```bash
   ./gradlew assembleDebug
   ```

The debug APK is written to `app/build/outputs/apk/debug/app-debug.apk`.

The repository includes `gradle-wrapper.properties`. The `gradlew` launcher uses a locally installed Gradle 8.2 when available; otherwise it downloads the official Gradle 8.2 distribution into the user Gradle cache and runs it. Android Studio can also sync and build the project after Gradle 8.2 is available.

## GitHub Actions

The workflow at `.github/workflows/build.yml` runs on every push to `main` and on manual dispatch. It installs JDK 17 and Gradle 8.2, runs `./gradlew assembleDebug`, and uploads `app-debug.apk` as the `app-debug` artifact. Push the project to a GitHub repository with the default branch named `main`, then open **Actions > Android Debug APK** and download the artifact from a successful run.

## Install

1. Transfer `app-debug.apk` to the Android phone.
2. Open it and allow installation from the file manager/browser if Android asks.
3. Launch **Pool Aim Assist**.
4. Grant **Display over other apps** when prompted.
5. Grant notification permission on Android 13+ so the persistent service controls are visible.
6. Tap **Start Overlay**, then approve Android's screen-capture confirmation.

The app requests no camera, microphone, or Internet permission. Screen frames are processed locally.

## Calibration and use

1. Start the overlay and approve screen capture.
2. Return to Pool Aim Assist and tap **Calibrate**.
3. On the frozen capture, tap the inner table-cushion corners in order: top-left, top-right, bottom-right, bottom-left.
4. Tap the centre of the cue ball and press **Save calibration**.
5. Return to the game. The overlay draws detected balls, the short white guide segment, and the projected cushion path.
6. Use the persistent notification's **STOP** action to temporarily make the overlay touchable; use **AIM** to restore touch passthrough. **Stop** ends the overlay service. The capture notification also has a **Stop** action.
7. To recalibrate, tap **Calibrate** again and save a new set of points. To clear the saved calibration, use Android app storage settings (or reinstall the app).

## Notes

- MediaProjection requires a fresh user consent flow for each capture session. Android 14 also enforces one-use projection tokens and foreground-service type declarations; the app obtains a new token through the system consent dialog each time.
- The CV detector is heuristic and depends on table colour, game graphics, display scaling, and cue-line visibility. The 80 ms target is device-dependent and is not guaranteed on every phone.
- The overlay uses screen coordinates. If the game changes orientation or display resolution after calibration, calibrate again.
