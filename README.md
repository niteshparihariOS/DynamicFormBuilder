# Dynamic Form Builder (Server-Driven UI)

## Overview

This project is a dynamic Server-Driven UI (SDUI) form builder built using SwiftUI and Swift.

The UI is fully generated from a local JSON payload without relying on hardcoded screens or static layouts.

The app dynamically:
- Parses polymorphic JSON components
- Renders SwiftUI views based on backend-driven types
- Applies global theming
- Handles dynamic form state
- Validates required fields
- Safely ignores unsupported component types

The application is fully offline and loads the JSON from the local app bundle.

---

# Features

## Dynamic Component Rendering

The form engine dynamically renders components based on the `type` field from JSON.

Supported components:

### TEXT
Supports multiple subtypes:
- PLAIN
- MULTILINE
- NUMBER
- URI
- SECURE

Features:
- Dynamic placeholders
- Keyboard types
- Secure input
- Multi-line support
- Character limit enforcement
- Regex validation
- Inline error handling

---

### DROPDOWN

Supports:
- Single Select
- Multi Select

Features:
- Dynamic option rendering
- ID-based value mapping
- Default values
- Validation support

---

### TOGGLE

Standard boolean toggle switch.

---

### CHECKBOX

Features:
- Dynamic labels
- Validation support
- Metadata-driven clickable text styling

---

# Screenshots

## Light Mode

![Light Mode](README_Assets/form_light.png)

---

## Dark Mode

![Dark Mode](README_Assets/form_dark.png)

---

## Validation State

![Validation](README_Assets/validation.png)

---

# Architecture

The project follows a lightweight MVVM architecture combined with Server-Driven UI principles.

## Project Structure

```text
DynamicFormBuilder

┣ Models
┃ ┣ Components
┃ ┣ Enums
┃ ┣ FormField.swift
┃ ┣ FormPayload.swift
┃ ┣ FormValue.swift
┃ ┣ SafeField.swift
┃ ┗ Theme.swift
┃
┣ Resources
┃ ┗ form.json
┃
┣ Utilities
┃ ┣ Color+Hex.swift
┃ ┗ JSONLoader.swift
┃
┣ ViewModels
┃ ┗ DynamicFormViewModel.swift
┃
┣ Views
┃ ┣ Components
┃ ┗ ContentView.swift
┃
┣ Assets.xcassets
┣ DynamicFormBuilderApp.swift
```

---

# Polymorphic Parsing Strategy

The project uses polymorphic decoding to dynamically map JSON component types into strongly typed Swift models.

Core parsing components:
- `FormField`
- `SafeField`
- `FieldType`

Example:

```json
{
  "type": "TEXT"
}
```

is dynamically decoded into:

```swift
.text(TextFieldComponent)
```

---

# Defensive Parsing

Unknown or malformed component types are ignored safely without crashing the app.

Example:

```json
{
  "type": "DATE_PICKER"
}
```

Unsupported fields are skipped gracefully during decoding.

This ensures resilience against backend schema evolution.

---

# State Management

Dynamic form state is centrally managed using:

```swift
@Published var values: [String: FormValue]
```

Instead of relying on `[String: Any]`, the app uses a strongly typed enum:

```swift
enum FormValue
```

Supported value types:
- text
- bool
- singleSelect
- multiSelect

This improves:
- Type safety
- Scalability
- Maintainability

---

# Validation

Validation is triggered when the Save button is tapped.

Supported validations:
- Required field validation
- Regex validation
- Multi-select validation
- Checkbox acceptance validation
- Character limit enforcement

Validation errors are displayed inline below the related field.

---

# Theming

The UI theme is fully driven by the JSON payload.

Supported theme properties:
- background_color
- text_color
- border_color
- error_color

Hex color strings are converted dynamically into SwiftUI `Color`.

Invalid or malformed colors fallback safely without crashing.

---

# Product & Edge Case Decisions

## 1. Unsupported Component Handling

Unknown component types are ignored instead of failing the entire decoding process.

Reason:
Backend-driven schemas evolve over time. The UI should remain stable even if unsupported fields are introduced.

---

## 2. Validation Timing

Validation occurs only on Save button tap rather than during typing.

Reason:
This provides a cleaner UX and avoids noisy premature validation errors.

---

## 3. Max Length Enforcement

Character limits are enforced for both typing and paste operations.

Reason:
Ensures consistent validation behavior regardless of input method.

---

## 4. Invalid Theme Fallback

Malformed hex values fallback safely to default colors.

Reason:
Prevents UI crashes caused by backend configuration mistakes.

---

# Optional Enhancements Implemented

- Regex validation support
- Clickable checkbox metadata styling
- Keyboard dismissal toolbar
- Multi-select dropdown support
- Dark mode compatibility improvements
- Unit tests for parsing

---

# Challenges Faced

## Dynamic Polymorphic Parsing

Handling backend-driven component rendering while maintaining strong typing and scalability required a custom decoding strategy using enums and wrapper models.

---

## Dynamic SwiftUI Bindings

Managing reusable bindings for dynamically generated form fields required abstraction using a strongly typed `FormValue` enum.

---

# Testing Performed

Tested scenarios include:
- Required field validation
- Dark mode support
- Unsupported JSON types
- Invalid theme values
- Character limit enforcement
- Multi-select persistence
- Keyboard dismissal behavior
- Regex validation
- Form reset after successful submission

---

# What I Would Improve With More Time

- Full clickable URL interaction using AttributedString
- Dynamic focus traversal between fields
- Accessibility improvements
- Snapshot/UI testing
- Better reusable design system
- More advanced dropdown presentation
- Async backend integration support

---

# Requirements

- iOS 16+
- Xcode 15+
- SwiftUI
- Swift 5+

---

# Running The Project

1. Open the project in Xcode
2. Select an iOS 16+ simulator
3. Run the application
4. The app loads the local `form.json` automatically

---

# AI Collaboration

AI-assisted tools were used during architecture exploration, debugging, validation improvements, and SwiftUI implementation refinements.

Detailed interaction logs are included in:

```text
AI_COLLABORATION_LOG.md
```
