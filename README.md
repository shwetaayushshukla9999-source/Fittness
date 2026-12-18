# Aarogya AI — Flutter starter

## What this is
A cross-platform Flutter source-code starter. It is not itself an APK.

## Build an Android APK using GitHub Actions (no personal computer required)
1. Download and extract this ZIP on your Android tablet.
2. In a browser, sign in to GitHub and create a new **private** repository.
3. In the repository, use **Add file → Upload files**. Upload the extracted project files and folders, including the hidden `.github/workflows/android-apk.yml` file. If the mobile site makes folder upload difficult, use GitHub's desktop-site option in the browser.
4. Commit the upload to the `main` branch.
5. Open the repository's **Actions** tab and select **Build Android APK**.
6. Choose **Run workflow** if it has not started automatically.
7. When the run finishes successfully, open that run, scroll to **Artifacts**, and download `aarogya-ai-android-apk`.
8. Extract the artifact ZIP to get `app-release.apk`. Tap the APK to install it. Android may ask you to allow installation from that browser/files app; only allow it for this APK you built from your own repository.

## Important
- GitHub account and internet access are required for the cloud build.
- Keep the repository private. Do not upload real medical reports, personal health data, passwords or API keys.
- This starter currently contains a UI foundation, not a connected health product. The AI chat is a placeholder. Food photo recognition, calorie database, report parsing, cloud profiles, authentication, Health Connect and Apple HealthKit are not implemented yet.
- iOS builds require Apple's toolchain on macOS and signing for installation/distribution. This workflow only builds Android.
