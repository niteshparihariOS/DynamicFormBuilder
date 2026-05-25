//
//  DynamicTextFieldView.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//
import SwiftUI

struct DynamicTextFieldView: View {

    let component: TextFieldComponent

    @Binding var text: String

    let error: String?

    let theme: Theme?

    @FocusState private var isFocused: Bool

    var body: some View {

        VStack(alignment: .leading, spacing: 8) {

            if let label = component.label {

                Text(label)
                    .foregroundColor(
                        Color(
                            uiColor: .label
                        )
                    )
            }

            inputField
                .padding()
                .background(
                    Color(
                        uiColor:
                            .secondarySystemBackground
                    )
                )
                .foregroundColor(
                    Color(uiColor: .label)
                )
                .accentColor(
                    Color(uiColor: .label)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(
                            error == nil
                            ? Color(hex: theme?.borderColor)
                            : .red,
                            lineWidth: 1
                        )
                )

            if let error {

                Text(error)
                    .font(.caption)
                    .foregroundColor(.red)
            }

            if let maxLength = component.maxLength {

                HStack {

                    Spacer()

                    Text("\(text.count)/\(maxLength)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
    }

    @ViewBuilder
    private var inputField: some View {

        switch component.subtype {

        case .secure:

            SecureField(
                component.placeholder ?? "",
                text: validatedBinding
            )
            .focused($isFocused)

        case .multiline:

            TextEditor(text: validatedBinding)
                .frame(minHeight: 120)
                .focused($isFocused)

        default:

            TextField(
                component.placeholder ?? "",
                text: validatedBinding
            )
            .focused($isFocused)
            .keyboardType(keyboardType)
        }
    }

    private var validatedBinding: Binding<String> {

        Binding<String>(

            get: {
                text
            },

            set: { newValue in

                if let maxLength = component.maxLength {

                    text = String(
                        newValue.prefix(maxLength)
                    )

                } else {

                    text = newValue
                }
            }
        )
    }

    private var keyboardType: UIKeyboardType {

        switch component.subtype {

        case .number:
            return .numberPad

        case .uri:
            return .URL

        default:
            return .default
        }
    }
}
