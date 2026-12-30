# Changelog

All notable commit-by-commit progressions for this project are documented in this file (most recent first).

---

## [756619d] - 2026-12-30 13:47:26 IST

- **Progression**: `43da83f` --> `16e6da0` --> `756619d`
- **Old Commit Hash**: `43da83f`
- **New Commit Hash**: `756619d`
- **Timestamp (IST)**: `2026-12-30 13:47:26 IST`
- **Commit Message**: `Text-to-speech`

### Progression Summary
Upgraded `tts_player_service.dart` into a shared, chunk-based player with Play, Pause, Resume and Stop that continues from the current sentence instead of restarting.
Added `audioText` to `ProcessedDocumentResult` so users can hear the full simplified document, and wired one active player across result cards in `results_view.dart`.
Added `test/tts_player_test.dart` covering chunking, playback lifecycle, error handling, and the results screen controls (`flutter analyze` 0 errors, `flutter test` 22/22 passed).

### Keylogger Report
The newest keylogger file remains `setup/keylogger/Windows/logs/2026-12-24__14-34-26.log` (1,928 bytes, last updated `2026-12-24 14:57:35`).
No keylogger file was generated for today's `2026-12-30` session, so the text-to-speech controls and commit ran without an active keylogger session.
The latest log contains no references to audio, play, pause, resume, or stop, and all 4 staged files were verified with `flutter analyze` and `flutter test` before committing.

---

## [71a6530] - 2026-12-27 15:07:23 IST

- **Progression**: `f2c5b41` --> `8e6ff93` --> `71a6530`
- **Old Commit Hash**: `f2c5b41`
- **New Commit Hash**: `71a6530`
- **Timestamp (IST)**: `2026-12-27 15:07:23 IST`
- **Commit Message**: `Next-step guidance`

### Progression Summary
Updated `document_processing_service.dart` with `extractRequiredActions` to extract only explicit requirement sentences without inventing instructions.
Added an interactive "What Should I Do Next?" checklist (`CheckboxListTile` items with completion strikethrough) in `results_view.dart`.
Displayed an honest empty-checklist message when no action items are present in the document.
Added unit tests in `test/action_checklist_test.dart` (`flutter analyze` 0 errors, `flutter test` 15/15 passed).

### Keylogger Report
The newest keylogger file remains `setup/keylogger/Windows/logs/2026-12-24__14-34-26.log` (1,928 bytes, last updated `2026-12-24 14:57:35`).
No keylogger file was generated for today's `2026-12-27` session, so the next-step checklist feature and commit ran without an active keylogger session.
All 3 staged files were verified with `flutter analyze` and `flutter test` prior to committing.

---

## [f2c5b41] - 2026-12-27 15:03:47 IST

- **Progression**: `9829cee` --> `6c4f7f5` --> `f2c5b41`
- **Old Commit Hash**: `9829cee`
- **New Commit Hash**: `f2c5b41`
- **Timestamp (IST)**: `2026-12-27 15:03:47 IST`
- **Commit Message**: `AI simplification`

### Progression Summary
Added `http` to `pubspec.yaml` and created `ai_simplifier_service.dart` for plain-English document simplification.
Integrated an OpenAI-compatible `/v1/chat/completions` backend with an offline deterministic plain-English fallback.
Wired `AiSimplifierService.simplify` into `document_processing_service.dart` to preserve numbers, dates, and obligations.
Added unit tests in `test/ai_simplifier_test.dart` (`flutter analyze` 0 errors, `flutter test` 13/13 passed).

### Keylogger Report
The newest keylogger file remains `setup/keylogger/Windows/logs/2026-12-24__14-34-26.log` (1,928 bytes, last updated `2026-12-24 14:57:35`).
No keylogger file was generated for today's `2026-12-27` session, so the AI simplification feature and commit ran without an active keylogger session.
All 5 staged files were verified with `flutter analyze` and `flutter test` prior to committing.

---

## [9829cee] - 2026-12-27 14:59:59 IST

- **Progression**: `e9bedc0` --> `0619666` --> `9829cee`
- **Old Commit Hash**: `e9bedc0`
- **New Commit Hash**: `9829cee`
- **Timestamp (IST)**: `2026-12-27 14:59:59 IST`
- **Commit Message**: `Results screen`

### Progression Summary
Updated `document_processing_service.dart` to extract important information, deadlines, and required actions from document text.
Redesigned `results_view.dart` to display structured cards with Summary, Important Information, Deadlines, and Required Actions sections.
Preserved category chips, partial OCR warnings, and error states for failed extractions.
Verified with `flutter analyze` (0 errors) and `flutter test` (12/12 passed) before committing.

### Keylogger Report
The newest keylogger file remains `setup/keylogger/Windows/logs/2026-12-24__14-34-26.log` (1,928 bytes, last updated `2026-12-24 14:57:35`).
No keylogger file was generated for today's `2026-12-27` session, so the Results screen updates and commit ran without an active keylogger session.
Both staged files were verified with `flutter analyze` and `flutter test` prior to committing.

---

## [e9bedc0] - 2026-12-27 14:53:19 IST

- **Progression**: `38203ef` --> `d153ef1` --> `e9bedc0`
- **Old Commit Hash**: `38203ef`
- **New Commit Hash**: `e9bedc0`
- **Timestamp (IST)**: `2026-12-27 14:53:19 IST`
- **Commit Message**: `Processing engine`

### Progression Summary
Created `document_processing_service.dart` to orchestrate PDF extraction, OCR, document classification, and summary generation.
Created `processed_documents_store.dart` as a shared `ValueNotifier` store for processed document results.
Updated `results_view.dart` to display classified summaries, partial OCR warnings, and extraction errors.
Verified with `flutter analyze` (0 errors) and `flutter test` (12/12 passed) before committing.

### Keylogger Report
The newest keylogger file remains `setup/keylogger/Windows/logs/2026-12-24__14-34-26.log` (1,928 bytes, last updated `2026-12-24 14:57:35`).
No keylogger file was generated for today's `2026-12-27` session, so the processing engine and commit ran without an active keylogger session.
All 3 staged files were verified with `flutter analyze` and `flutter test` prior to committing.

---

## [38203ef] - 2026-12-27 14:47:59 IST

- **Progression**: `c668d6f` --> `ae17597` --> `38203ef`
- **Old Commit Hash**: `c668d6f`
- **New Commit Hash**: `38203ef`
- **Timestamp (IST)**: `2026-12-27 14:47:59 IST`
- **Commit Message**: `Document classification`

### Progression Summary
Created `document_classifier_service.dart` to automatically classify documents into Bank, Government, Legal, Education, and General.
Implemented keyword-based scoring across document title and content, returning the winning category, confidence, and matched keywords.
Added `General` as the default fallback when no domain-specific keywords match.
Added unit tests in `test/document_classifier_test.dart` covering all 5 categories (`flutter analyze` 0 errors, `flutter test` 12/12 passed).

### Keylogger Report
The newest keylogger file remains `setup/keylogger/Windows/logs/2026-12-24__14-34-26.log` (1,928 bytes, last updated `2026-12-24 14:57:35`).
No keylogger file was generated for today's `2026-12-27` session, so the document classification feature and commit ran without an active keylogger session.
Both staged files were verified with `flutter analyze` and `flutter test` prior to committing.

---

## [c668d6f] - 2026-12-27 14:41:49 IST

- **Progression**: `eb0bc57` --> `4260baf` --> `c668d6f`
- **Old Commit Hash**: `eb0bc57`
- **New Commit Hash**: `c668d6f`
- **Timestamp (IST)**: `2026-12-27 14:41:49 IST`
- **Commit Message**: `OCR Integration`

### Progression Summary
Added `google_mlkit_text_recognition` to `pubspec.yaml` for on-device Latin OCR on Android and iOS.
Created `ocr_text_extractor_service.dart` with `extractFromImagePath` and `evaluateRecognizedText` quality checks.
Handled empty/no-text images with a retake prompt and unclear/incomplete extractions with a `partial` warning.
Added unit tests in `test/ocr_extractor_test.dart` (`flutter analyze` 0 errors, `flutter test` 7/7 passed).

### Keylogger Report
The newest keylogger file remains `setup/keylogger/Windows/logs/2026-12-24__14-34-26.log` (1,928 bytes, last updated `2026-12-24 14:57:35`).
No keylogger file was generated for today's `2026-12-27` session, so the OCR integration and commit ran without an active keylogger session.
All 4 staged files were verified with `flutter analyze` and `flutter test` prior to committing.

---

## [eb0bc57] - 2026-12-27 14:36:27 IST

- **Progression**: `ae782ee` --> `3bfc7ac` --> `eb0bc57`
- **Old Commit Hash**: `ae782ee`
- **New Commit Hash**: `eb0bc57`
- **Timestamp (IST)**: `2026-12-27 14:36:27 IST`
- **Commit Message**: `PDF Extraction`

### Progression Summary
Added `syncfusion_flutter_pdf` to `pubspec.yaml` for offline multi-page PDF parsing and text extraction.
Created `pdf_text_extractor_service.dart` to extract text page-by-page with `--- Page N ---` markers.
Added friendly error handling for empty, corrupted/unreadable, password-protected, and image-only PDFs.
Added unit tests in `test/pdf_extractor_test.dart` (`flutter analyze` 0 errors, `flutter test` 4/4 passed).

### Keylogger Report
The newest keylogger file remains `setup/keylogger/Windows/logs/2026-12-24__14-34-26.log` (1,928 bytes, last updated `2026-12-24 14:57:35`).
No keylogger file was generated for today's `2026-12-27` session, so the PDF extraction service and commit ran without an active keylogger session.
All 4 staged files were verified with `flutter analyze` and `flutter test` prior to committing.

---

## [ae782ee] - 2026-12-27 14:32:31 IST

- **Progression**: `49e4fb6` --> `3c35efe` --> `ae782ee`
- **Old Commit Hash**: `49e4fb6`
- **New Commit Hash**: `ae782ee`
- **Timestamp (IST)**: `2026-12-27 14:32:31 IST`
- **Commit Message**: `Document library`

### Progression Summary
Implemented `my_documents_view.dart` with document cards displaying names, categories, formatted dates, and summary snippets.
Added a live search bar and horizontal category filter chips (`All`, `Legal`, `Finance`, `Study`, `Medical`).
Added tap-to-open detail bottom sheets and delete functionality with an Undo `SnackBar` plus empty-state filter reset.
Verified with `flutter analyze` (0 errors) and `flutter test` (passed) before committing.

### Keylogger Report
The newest keylogger file remains `setup/keylogger/Windows/logs/2026-12-24__14-34-26.log` (1,928 bytes, last updated `2026-12-24 14:57:35`).
No keylogger file was generated for today's `2026-12-27` session, so the My Documents implementation and commit ran without an active keylogger session.
The staged file was verified with `flutter analyze` and `flutter test` prior to committing.

---

## [49e4fb6] - 2026-12-27 14:29:45 IST

- **Progression**: `31c5369` --> `1fafe19` --> `49e4fb6`
- **Old Commit Hash**: `31c5369`
- **New Commit Hash**: `49e4fb6`
- **Timestamp (IST)**: `2026-12-27 14:29:45 IST`
- **Commit Message**: `Camera Scanner`

### Progression Summary
Added `image_picker` and `image_cropper` to `pubspec.yaml` and configured `CAMERA` permission and `UCropActivity` in `AndroidManifest.xml`.
Created `scan_document_screen.dart` with camera capture, image preview, retake, crop, and accept scan actions.
Wired a Scan Camera button in `upload_view.dart` so accepted scans flow directly into the upload queue.
Verified all changes with `flutter analyze` (0 errors) and `flutter test` (passed) before committing.

### Keylogger Report
The newest keylogger file remains `setup/keylogger/Windows/logs/2026-12-24__14-34-26.log` (1,928 bytes, last updated `2026-12-24 14:57:35`).
No keylogger file was generated for today's `2026-12-27` session, so the camera scanner feature and commit ran without an active keylogger session.
All 5 staged files were verified with `flutter analyze` and `flutter test` prior to committing.

---

## [31c5369] - 2026-12-27 14:24:15 IST

- **Progression**: `c3bc6b4` --> `f4d2834` --> `31c5369`
- **Old Commit Hash**: `c3bc6b4`
- **New Commit Hash**: `31c5369`
- **Timestamp (IST)**: `2026-12-27 14:24:15 IST`
- **Commit Message**: `Document Upload`

### Progression Summary
Added `file_picker` to `pubspec.yaml` and created `uploaded_document.dart` to track file metadata, bytes, progress, and upload status.
Updated `upload_view.dart` to support picking PDF, JPG, JPEG, and PNG files with format and 15 MB size validation.
Implemented image thumbnail previews (`Image.memory`) for images, PDF icon previews, and animated upload progress indicators.
Verified all changes with `flutter analyze` (0 errors) and `flutter test` (passed) before committing.

### Keylogger Report
The newest keylogger file remains `setup/keylogger/Windows/logs/2026-12-24__14-34-26.log` (1,928 bytes, last updated `2026-12-24 14:57:35`).
No keylogger file was generated for today's `2026-12-27` session, so the document upload feature and commit ran without an active keylogger session.
All 4 staged files were verified with `flutter analyze` and `flutter test` prior to committing.

---

## [c3bc6b4] - 2026-12-25 22:02:34 IST

- **Progression**: `23b94c0` --> `aae40ad` --> `c3bc6b4`
- **Old Commit Hash**: `23b94c0`
- **New Commit Hash**: `c3bc6b4`
- **Timestamp (IST)**: `2026-12-25 22:02:34 IST`
- **Commit Message**: `Onboarding`

### Progression Summary
Created `onboarding_screen.dart` with a 3-step `PageView` explaining Upload, Simplify, and Understand.
Added a top-right Skip button, animated step indicator dots, and Next / Get Started actions.
Wired `OnboardingScreen` into `app.dart` as the initial route before transitioning to `HomeScreen`.
Updated `test/widget_test.dart` to verify all 3 onboarding steps and Get Started (`flutter analyze` 0 errors, `flutter test` passed).

### Keylogger Report
The newest keylogger file remains `setup/keylogger/Windows/logs/2026-12-24__14-34-26.log` (1,928 bytes, last updated `2026-12-24 14:57:35`).
No keylogger file was generated for today's `2026-12-25` session, so the onboarding implementation and commit ran without an active keylogger session.
All 3 staged files were verified with `flutter analyze` and `flutter test` before committing.

---

## [23b94c0] - 2026-12-25 21:50:26 IST

- **Progression**: `f2ae3bf` --> `1f028ca` --> `23b94c0`
- **Old Commit Hash**: `f2ae3bf`
- **New Commit Hash**: `23b94c0`
- **Timestamp (IST)**: `2026-12-25 21:50:26 IST`
- **Commit Message**: `Home Screen`

### Progression Summary
Redesigned `dashboard_view.dart` into a modern Home screen with DocuSimplify branding, an Offline chip, and a welcome hero card.
Added a full-width Upload Document CTA, a Recent Documents section with sample `DocumentItem` cards, and a "View all" link.
Added a 3-step "How it works" instructions card explaining Upload, Simplify, and Offline Review.
Updated `test/widget_test.dart` to verify all new Home screen sections (`flutter analyze` 0 errors, `flutter test` passed).

### Keylogger Report
The newest keylogger file remains `setup/keylogger/Windows/logs/2026-12-24__14-34-26.log` (1,928 bytes, last updated `2026-12-24 14:57:35`).
No keylogger file was generated for today's `2026-12-25` session, so the Home screen updates and commit ran without an active keylogger session.
Both staged files were verified with `flutter analyze` and `flutter test` prior to committing.

---

## [f2ae3bf] - 2026-12-25 21:41:49 IST

- **Progression**: `5a52d82` --> `7b5b6c2` --> `f2ae3bf`
- **Old Commit Hash**: `5a52d82`
- **New Commit Hash**: `f2ae3bf`
- **Timestamp (IST)**: `2026-12-25 21:41:49 IST`
- **Commit Message**: `Navigation`

### Progression Summary
Implemented 5-tab navigation in `home_screen.dart` for Home, Upload, My Documents, Results, and Settings.
Added a tab history stack with `PopScope` and an `AppBar` `BackButton` for working back navigation across visited tabs.
Created `upload_view.dart`, `my_documents_view.dart`, and `results_view.dart`, and wired quick actions in `dashboard_view.dart`.
Updated `test/widget_test.dart` to verify all 5 destinations and back navigation (`flutter analyze` 0 errors, `flutter test` passed).

### Keylogger Report
The newest keylogger file remains `setup/keylogger/Windows/logs/2026-12-24__14-34-26.log` (1,928 bytes, last updated `2026-12-24 14:57:35`).
No keylogger file was generated for today's `2026-12-25` session, so the navigation implementation and commit ran without an active keylogger session.
All 6 staged files were verified with `flutter analyze` and `flutter test` before committing.

---

## [5a52d82] - 2026-12-25 21:34:13 IST

- **Progression**: `9767ac5` --> `5a52d82`
- **Old Commit Hash**: `9767ac5`
- **New Commit Hash**: `5a52d82`
- **Timestamp (IST)**: `2026-12-25 21:34:13 IST`
- **Commit Message**: `Reusable components`

### Progression Summary
Added a custom editorial-teal and alabaster/obsidian-pine color palette in `app_colors.dart` for both light and dark modes.
Defined an offline-safe typographic scale in `app_typography.dart` and full Material 3 component overrides in `app_theme.dart`.
Added `ThemeController` in `theme_controller.dart` and wired it into `app.dart` for live theme switching.
Updated `settings_view.dart` with a System / Light / Dark segmented theme selector and consistent rounded icons.

### Keylogger Report
The newest keylogger file is `setup/keylogger/Windows/logs/2026-12-24__14-34-26.log` (1,928 bytes, last updated `2026-12-24 14:57:35`).
No keylogger file was generated for today's `2026-12-25` session, so the 2026-12-25 theme edits and commit were performed without an active keylogger session.
All 7 modified/new theme files were verified with `flutter analyze` (0 errors) and `flutter test` (1/1 passed) prior to committing.

---

## [2286752] - 2026-12-24 12:44:58 IST

- **Progression**: `0bc95d4` --> `2286752`
- **Old Commit Hash**: `0bc95d4`
- **New Commit Hash**: `2286752`
- **Timestamp (IST)**: `2026-12-24 12:44:58 IST`
- **Commit Message**: `Project Analysis`

### Progression Summary
Analyzed the workspace structure and checked Flutter, Dart, Android SDK, Java, Python, Git, and Node tooling.
Moved `.agents/` out of `setup/` to the repository root so `commit-progression-changelog-builder` lives at `.agents/skills/`.
Updated skill path references in `opencode.json`, `PROMPT.md`, `setup/AGENTS.md`, `setup/COMMIT_COMMAND.md`, and `setup/README.md`.
All 7 files were committed cleanly without modifying `Source-Code/` or any unrelated template files.

### Keylogger Report
`setup/keylogger/Windows/logs/2026-12-24__12-43-12.log` (110 bytes) captures activity in VS Code (`Welcome - Common-Template`).
It records running `git add .` (with a minor backspace correction) followed by typing the commit message `Project Analysis`.
The log matches this checkpoint directly, confirming manual staging and commit message entry in this session.
No unrelated edits or external application activity appear in this log snippet.

---

## [a2b4a70] - 2026-12-10 23:51:22 IST

- **Progression**: `a46535e` --> `57bde24` --> `a2b4a70`
- **Old Commit Hash**: `a46535e`
- **New Commit Hash**: `a2b4a70`
- **Timestamp (IST)**: `2026-12-10 23:51:22 IST`
- **Commit Message**: `chore(template): single-copy agent layout and 5-step build prompt`

### Progression Summary
Removed the duplicate root .agents/, keylogger/ and .opencode/commands copies so setup/ is the single home for the agent.
Added a root opencode.json that registers the nested skill, loads setup/AGENTS.md and defines /commit from setup/COMMIT_COMMAND.md.
Renamed the app folder SRC/ to Source-Code/ and rewrote PROMPT.md as a five-step build plan with commit checkpoints, screenshots, APK and AAB output.
Deleted the 53.63 MB apk/app-release.apk artifact and repointed setup docs, SKILL.md and update_changelog.py to setup/ paths.

### Keylogger Report
setup/keylogger/Windows/logs/2026-12-10__22-20-26.log (6.8 KB) covers this session in VS Code on application-02.
It records the OpenCode chat asking which files matter, the request to stop duplicating the agent, and the SRC to Source-Code rename.
It also shows edits to PROMPT.md, README.md and COMMIT_COMMAND.md, plus typing /commit.
A newer log, 2026-12-10__23-00-00.log, is empty, and no root keylogger/ logs exist because that folder was removed.

---

## [a46535e] - 2026-12-10 22:34:40 IST

- **Progression**: `None (Initial Commit)` --> `a46535e`
- **Old Commit Hash**: `None (Initial Commit)`
- **New Commit Hash**: `a46535e`
- **Timestamp (IST)**: `2026-12-10 22:34:40 IST`
- **Commit Message**: `first commit on the opencode`

### Progression Summary
Added the commit-progression-changelog-builder skill and the /commit slash command.
Documented the mandatory two-commit changelog workflow in AGENTS.md and PROMPT.md.
Promoted the keylogger to keylogger/ with logs/.gitkeep tracked and binaries/logs ignored.
Captured the initial project template (docs, assets, APK) in the repository's first commit.

### Keylogger Report
keylogger/Windows/logs/ contains only .gitkeep; no promoted-keylogger .log exists for this session.
The active keylogger is klog_main.exe (pid 11636) running from setup/keylogger/Windows/, writing to setup logs.
Its newest log, 2026-12-10__22-20-26.log, records the VS Code edits and git add/commit typing behind this commit.
No root-path keylog matched this commit; start the promoted keylogger/Windows copy to populate that folder.

---
