//
//  DynamicTextFieldWrapper.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import SwiftUI

struct DynamicTextFieldWrapper: View {

    let component: TextFieldComponent

    @ObservedObject var viewModel:
        DynamicFormViewModel

    let theme: Theme?

    var body: some View {

        DynamicTextFieldView(
            component: component,
            text: binding,
            error: viewModel.errors[component.id],
            theme: theme
        )
        .onChange(of: currentText) { newValue in

            if let maxLength = component.maxLength,
               newValue.count > maxLength {

                let limited = String(
                    newValue.prefix(maxLength)
                )

                viewModel.values[component.id] =
                    .text(limited)
            }
        }
    }

    private var currentText: String {

        if case .text(let value) =
            viewModel.values[component.id] {

            return value
        }

        return ""
    }

    private var binding: Binding<String> {

        Binding {

            currentText

        } set: { newValue in

            viewModel.values[component.id] =
                .text(newValue)
        }
    }
}
