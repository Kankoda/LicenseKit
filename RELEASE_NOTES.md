# Release Notes

LicenseKit honors semantic versioning, with the following strategy:

* Deprecations can happen at any time.
* Deprecations are removed in `major` updates.
* Breaking changes should only occur in `major` updates.
* Breaking changes *can* occur in `minor` and `patch` updates, if the alternative is worse.

These release notes cover the current major version. See older versions for older release notes.



## 2.4.3

This version removes old data from the license core model.



## 2.4.1 - 2.4.2

This version adds a new `Starter` license tier and increases the internal license cap. 



## 2.4

This version adds new license registration and validation views.

### ✨ Features

* `License.validate` has a new `isSwiftUIPreviewAllowed` parameter.
* `LicenseRegistrationView` is a new view that registers a license before drawing the content. 
* `LicenseValidationView` is a new view that validates a license before drawing the content. 



## 2.3

This version adds a max age to cached license services, to avoid unnecessary license validations.

### ✨ Features

* `LicenseServiceType.cached` has a new `maxAge` parameter that returns cached licenses without validation.

### 🐛 Bug fixes

* Cached services now handle cached license better and rethrow any `LicenseError`, as documented.

### 💥 Breaking Changes

* `LicenseServiceType.api` and `.gumroad` no longer has a cached parameter. Wrap them in `.cached(...)` instead.



## 2.2.0 - 2.2.x

LicenseKit 2.2.0-2.2.x adjust the XCFramework build process, which has been remade to not require a package project. We will patch this as we're discovering edge cases in various linking scenarios.

This results in cleaner builds without a build project, and updated workflows. The XCFramework includes dSyms, which we hope will make app submits easier, at the cost of a slightly larger download.

We still publish a zip with the dSyms, in case you need them.



## 2.2.1

This version reverts the package back to a dynamic framework to fix SwiftUI previews.

If this works (given that the build scripts are new) the static fix will have to wait until the next major update.

### 📦 Package

* `LicenseKit` is once again shipped as a dynamic framework.



## 2.2

This version converts the package to a static framework.

### 📦 Package

* `LicenseKit` is now shipped as a static framework.

### 🗑️ Deprecations

* `License.ValidationError` has been renamed back to `LicenseError`.



## 2.1.3

This version improves the license bundle validation.



## 2.1.2

This version builds the SDK with adjusted deployment targets.



## 2.1.1

This version builds the SDK with macOS 15 and Xcode 16.4.



## 2.1

This version adds more app-related types, and exposes license types at the root level.

### ✨ Features

* `LicenseApp` is a new namespace with app-specific views.
* `LicenseApp.LicenseFileDecryptionScreen` is a new view that can decrypt license files.
* `LicenseApp.LicenseKeyGeneratorScreen` is a new view that can generate license keys.
* `LicenseApp.LicenseInfoRow` is a new view that can show license info.
* `LicenseApp.LicenseInfoSection` is a new view that can list license info.
* `LicenseApp.LicenseInfoView` is a new view that can list all license info.
* `LicenseApp.LicenseServiceScreen` is a new view that can search for licenses.
* `LicenseManagerApp` does not compile on all platforms.

### 💡 Updates

* `LicenseServiceType` now implements `Sendable`.

### 🗑️ Deprecations

* `LicenseServiceType/encryptedFile` has been renamed to `licenseFile`.



## 2.0.1

This version adds some customer information that is needed by other products.



## 2.0

This version changes the license model, and removes unwanted types.

### ✨ New Features

* `Date+License` is now public.
* `License` has a new `expirationProductVersion`.
* `License.validate(...)` now allows optional values.
* `License.validate(...)` now allows validating environment.
* `License.validate(...)` now allows validating product version number.

### 🐛 Bugs

* `License.validate(...)`  has been removed.

### 💥 Breaking Changes

* `License.allowsExpiration` has been removed.
* `License.allowsExpirationInProduction` has been removed.
