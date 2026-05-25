//
//  DynamicFormViewModel.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import Foundation
import Combine

final class DynamicFormViewModel: ObservableObject {

    @Published var values: [String: FormValue] = [:]

    @Published var errors: [String: String] = [:]

    @Published var showSuccessAlert = false

    let payload: FormPayload?

    init() {

        self.payload = JSONLoader.loadForm()

        setupDefaults()
    }

    var fields: [FormField] {

        payload?.fields
            .compactMap { $0.field }
            .sorted(by: { $0.order < $1.order }) ?? []
    }

    func resetForm() {

        values.removeAll()

        errors.removeAll()

        setupDefaults()
    }

    private func setupDefaults() {

        for field in fields {

            switch field {

            case .text(let component):

                values[component.id] = .text("")

            case .toggle(let component):

                values[component.id] = .bool(false)

            case .dropdown(let component):

                if component.allowMultiple == true {

                    values[component.id] = .multiSelect(
                        component.defaultValues ?? []
                    )

                } else {

                    values[component.id] = .singleSelect(
                        component.defaultValues?.first ?? ""
                    )
                }

            case .checkbox(let component):

                values[component.id] = .bool(false)
            }
        }
    }

    func validateForm() -> Bool {

        errors.removeAll()

        for field in fields {

            switch field {

            case .text(let component):

                validateTextField(component)

            case .dropdown(let component):

                validateDropdown(component)

            case .checkbox(let component):

                validateCheckbox(component)

            case .toggle:
                break
            }
        }

        return errors.isEmpty
    }

    func submitForm() {

        if validateForm() {

            print("===== FORM VALUES =====")

            for (key, value) in values {

                switch value {

                case .text(let text):

                    print("\(key): \(text)")

                case .bool(let bool):

                    print("\(key): \(bool)")

                case .singleSelect(let value):

                    print("\(key): \(value)")

                case .multiSelect(let values):

                    print("\(key): \(values)")
                }
            }

            showSuccessAlert = true

            resetForm()
        }
    }

    private func validateTextField(
        _ component: TextFieldComponent
    ) {

        guard case .text(let value) =
                values[component.id] else {

            if component.required == true {

                errors[component.id] =
                    component.errorMessage ??
                    "Required field"
            }

            return
        }

        let trimmed = value.trimmingCharacters(
            in: .whitespacesAndNewlines
        )

        if component.required == true &&
            trimmed.isEmpty {

            errors[component.id] =
                component.errorMessage ??
                "Required field"

            return
        }

        if let regex = component.regex,
           !trimmed.isEmpty {

            let predicate = NSPredicate(
                format: "SELF MATCHES %@",
                regex
            )

            if !predicate.evaluate(with: trimmed) {

                errors[component.id] =
                    "Invalid format"
            }
        }
    }

    private func validateDropdown(
        _ component: DropdownComponent
    ) {

        guard component.required == true else {
            return
        }

        if component.allowMultiple == true {

            guard case .multiSelect(let values) =
                    self.values[component.id] else {

                errors[component.id] =
                    "Please select at least one option"

                return
            }

            if values.isEmpty {

                errors[component.id] =
                    "Please select at least one option"
            }

        } else {

            guard case .singleSelect(let value) =
                    self.values[component.id] else {

                errors[component.id] =
                    "Please select an option"

                return
            }

            if value.isEmpty {

                errors[component.id] =
                    "Please select an option"
            }
        }
    }

    private func validateCheckbox(
        _ component: CheckboxComponent
    ) {

        guard component.required == true else {
            return
        }

        guard case .bool(let value) =
                values[component.id] else {

            errors[component.id] =
                "Required"

            return
        }

        if value == false {

            errors[component.id] =
                "You must accept to continue"
        }
    }
}
