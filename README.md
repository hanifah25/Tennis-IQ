# Tennis IQ

A Flutter starter project for a premium tennis training and performance app.

## Current prototype features

- Premium dark green Tennis IQ interface
- Home dashboard and bottom navigation
- Serve Lab camera preview and video recording (device support required)
- Local video file saving
- Training, Statistics, and Profile placeholder screens

## Important limitation

This starter records video; it does **not** yet calculate ball speed or perform AI stroke analysis. Serve speed estimation is a later development stage and must be calibrated and validated against a radar device before presenting results as accurate.

## Run locally

Install Flutter SDK, then run:

```bash
flutter pub get
flutter run
```

## GitHub Web upload

1. Open your existing GitHub repository.
2. Choose **Add file → Upload files**.
3. Extract this ZIP on your device/computer first.
4. Upload the contents of the `tennis_iq_github_upload` folder (not the ZIP itself).
5. Commit the files to your `main` branch.

The repository root should contain `pubspec.yaml`, `lib/`, `README.md`, and `analysis_options.yaml`.

## Camera permissions

### Android

In `android/app/src/main/AndroidManifest.xml`, add this permission above the `<application>` tag:

```xml
<uses-permission android:name="android.permission.CAMERA" />
```

For video recording with audio, also add:

```xml
<uses-permission android:name="android.permission.RECORD_AUDIO" />
```

Audio is not required for this prototype; omit the audio permission if you do not need it.

### iOS

Add `NSCameraUsageDescription` to `ios/Runner/Info.plist`:

```xml
<key>NSCameraUsageDescription</key>
<string>Tennis IQ uses the camera to record tennis practice.</string>
```

For video recording with audio, add `NSMicrophoneUsageDescription` as well.

## Suggested next milestones

1. Test the camera recording flow on a physical phone.
2. Add court calibration and video frame extraction.
3. Add ball detection/tracking.
4. Estimate serve speed with confidence indicators and validate against radar.
5. Add training history and player statistics.
