# Changelog

## [0.7.6] - 2026-12-14

### Added
- Added the Archify architecture build pipeline (`docs/architecture/archify/archify-build.sh`) with Google-style English comments to validate and deliver architecture JSON views into HTML artifacts and generate `index.html`.
- Added five validated Archify architecture views for `estahban_city`: `01-context`, `02-structure`, `03-flows`, `04-states`, and `estahban_city`.

## [0.7.5] - 2026-12-06

### Added
- Added `CONTRIBUTING.md` with contribution workflow and `LICENSE` file.

### Changed
- Updated `README.md` with a concise project overview and repository link.
- Updated `.gitignore` with clean section comments and Flutter/Android/symbol rules.
- Updated `profile_page.dart` and `pubspec.yaml` for `0.7.5`.
- Bumped version to `0.7.5` in `VERSION`.

### Fixed
- Replaced deprecated `authStore.model` usage with `authStore.record` and replaced `print` with `debugPrint` in `search_history_service.dart` to resolve `dart analyze` info warnings.

## [0.7.1] - 2026-10-20

### Added & Refined
- **Post Details:** Added a formatted creation date (`created`) with an icon next to the price section in `PostDetailPage`.
- **UI Styling:** Adjusted the font size of the "Contact Us" text (`تماس بگیرید`) to be more compact and visually balanced compared to standard numeric prices.
- **Data Model:** Extended `PostModel` to securely retrieve the system `created` autodate field from PocketBase.

## [0.6.9] - 2026-10-17

### Added
- **Post Gallery:** Added support for uploading multiple images (up to 4 items) for listings in `CreatePostPage` and `PostService`.
- **Image Slider & Full-Screen View:** Implemented horizontal preview, pagination dots, and a dedicated `FullScreenGalleryPage` with multi-touch zoom (`InteractiveViewer`) in `PostDetailPage`.

### Changed & Refactored
- Updated `PostModel` to retrieve expanded relations using the modern `record.get<T>()` method, removing deprecated `expand` warnings.
- Updated `PostDetailPage` to use `authStore.record` instead of the deprecated `authStore.model`.
- Cleaned up and reorganized dependencies in `pubspec.yaml` under standard sections.

## [0.6.3] - 2026-09-10

### Added / Changed
- **PocketBase Compatibility:** Fixed record expansion (`expand`) handling for user tiers to align with PocketBase v0.24.0+ in `PostModel`.
- **Search Filtering:** Restricted search results in `SearchPage` to only display posts from paid user tiers (`bronze`, `silver`, `gold`).
- **General Feeds:** Made tier filtering optional in `PostService`, allowing free-tier user posts to appear normally in home feeds and category pages.
- **App Updates:** Updated about page content and bumped version configurations in `VERSION` and `pubspec.yaml`.

## [0.6.2] - (2026-09-09)

### Changed
- **App Icons:** Updated and completed launcher and application icons for Android, iOS, and Web platforms.

## [0.6.1] - (2026-09-02)

### Added
- **Post Moderation System:** Implemented a moderation workflow adding `pending`, `approved`, and `rejected` statuses for newly created posts.
- **User Posts Management:** Created `MyPostsPage` and added `fetchMyPosts` to `PostService` allowing users to track the moderation status of their submissions.
- **Profile Integration:** Added a dedicated "My Posts" shortcut tile inside `ProfilePage` for convenient access to personal submission tracking.

### Changed
- **Post Visibility Control:** Restricted public post listings in `PostService` to exclusively display items with an `approved` status.

## [0.6.0] - (2026-08-30)

### Added
- **Search Feature:** Created a dedicated `feat_search` module containing `SearchPage` for filtering posts by title and description.
- **Search History:** Implemented `SearchHistoryService` to automatically record user search queries with the "دیوار استهبان: [query]" format in PocketBase.
- **Navigation:** Added the search tab to the bottom navigation bar (`MainNavigationPage`).

## [0.5.0] (2026-08-30)

### Added
- **Categories Architecture:** Introduced `CategoryModel` and `CategoryService` to manage hierarchical categories (parent-child relationship).
- **Categories Page:** Added a dedicated categories view with tree-like expandable items (`ExpansionTile`) in the main bottom navigation.
- **Category Filtering:** Implemented post filtering by category ID and created `CategoryPostsPage` to display posts belonging to a specific subcategory.
- **Enhanced Post Creation:** Updated `CreatePostPage` and `PostService` to support selecting and saving hierarchical categories for new posts.

### Changed
- **Navigation:** Updated `MainNavigationPage` to include the new categories tab in the bottom navigation bar.
- **Asset Structure:** Reorganized logo asset path structure.

## [0.3.0] (2026-08-29)

* **Feature Architecture Restructuring**: Migrated project files into a feature-based architecture (`feat_auth`, `feat_posts`, `feat_main`, `feat_about`) to enhance code scalability and maintainability.
* **Authentication & Profile Management**: Introduced complete login and profile pages (`login_page.dart`, `profile_page.dart`) with robust PocketBase session handling and user data rendering.
* **Post System & Performance**: Implemented efficient pagination and infinite scrolling mechanisms within `home_page.dart` and `post_service.dart` to optimize large dataset rendering.
* **Assets & UI Integration**: Added official application assets, including the app logo (`logo.png`), and updated the main navigation routing structure.

## [0.1.0] (2026-07-14)

* Initial release of Estahban City.
* Implemented user authentication with PocketBase.
* Added ad listing and detail view pages.
* Integrated local market features for Estahban citizens.
* Setup Flutter localization for Persian (RTL) support.