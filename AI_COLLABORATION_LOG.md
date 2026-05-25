# AI Collaboration Log

## AI Tools Used

- ChatGPT
- Xcode autocomplete

---

# How AI Was Used

AI assistance was used throughout the assignment for:
- Architecture brainstorming
- SwiftUI implementation guidance
- Polymorphic JSON parsing discussions
- Validation flow improvements
- Debugging compile/runtime issues
- UI/UX refinement
- Dark mode improvements
- README drafting

All generated code was reviewed, tested, and adjusted manually before final integration.

---

# Example Collaboration Iterations

## 1. Polymorphic JSON Parsing

### Goal
Implement a scalable Server-Driven UI architecture using dynamic JSON component decoding.

### AI Assistance
Used AI to explore:
- Enum-based polymorphic decoding
- Wrapper decoding approaches
- Safe decoding patterns

### Final Decision
Implemented:
- `FormField`
- `SafeField`
- `FieldType`

This approach provided:
- Strong typing
- Scalability
- Graceful handling of unsupported components

---

## 2. Defensive Parsing

### Goal
Prevent crashes when unsupported field types are received.

### AI Assistance
Discussed fallback parsing strategies and safe decoding wrappers.

### Final Decision
Unsupported field types are ignored gracefully instead of crashing the entire form.

Example:
```json
{
  "type": "DATE_PICKER"
}
```

This field is skipped safely during decoding.

---

## 3. Dynamic Form State

### Goal
Avoid using `[String: Any]` for dynamic form values.

### AI Assistance
Explored strongly typed state management approaches.

### Final Decision
Implemented:
```swift
enum FormValue
```

Benefits:
- Better type safety
- Cleaner validation
- Easier scalability

---

## 4. Validation Improvements

### Goal
Improve UX around validation and edge cases.

### AI Assistance
Discussed:
- Validation timing
- Regex support
- Character limit handling

### Final Decision
Implemented:
- Save-time validation
- Regex validation
- Hard max-length enforcement for typing and paste

---

## 5. Dark Mode Improvements

### Goal
Improve readability and native appearance in dark mode.

### AI Assistance
Reviewed adaptive system color strategies.

### Final Decision
Replaced hardcoded colors with:
```swift
Color(uiColor: .label)
Color(uiColor: .systemBackground)
Color(uiColor: .secondarySystemBackground)
```

This improved:
- Accessibility
- Native iOS appearance
- Theme consistency

---

## 6. Keyboard Handling

### Goal
Improve numeric keyboard dismissal UX.

### AI Assistance
Explored toolbar placement and keyboard dismissal approaches.

### Final Decision
Implemented:
- Global keyboard toolbar
- Done button support
- UIResponder-based keyboard dismissal

---

# Debugging & Manual Corrections

Several AI-generated suggestions required manual debugging and correction, including:
- Missing imports
- ObservableObject conformance issues
- Incorrect SwiftUI toolbar placement
- Max-length edge case handling
- Dark mode rendering inconsistencies

Each issue was manually tested and refined during implementation.

---

# Key Takeaways

AI significantly accelerated:
- Boilerplate generation
- SwiftUI iteration
- Architectural exploration

However:
- Manual debugging
- UX decisions
- Architecture validation
- Edge case handling

still required engineering judgment and hands-on testing.
