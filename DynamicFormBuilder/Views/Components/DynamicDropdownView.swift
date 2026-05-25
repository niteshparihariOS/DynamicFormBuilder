//
//  DynamicDropdownView.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import SwiftUI

struct DynamicDropdownView: View {

    let component: DropdownComponent

    @ObservedObject var viewModel: DynamicFormViewModel

    let theme: Theme?

    var body: some View {

        VStack(alignment: .leading, spacing: 8) {

            if let label = component.label {

                Text(label)
                    .foregroundColor(
                        Color(uiColor: .label)
                    )
            }

            if component.allowMultiple == true {

                multiSelectView

            } else {

                singleSelectView
            }

            if let error = viewModel.errors[component.id] {

                Text(error)
                    .font(.caption)
                    .foregroundColor(.red)
            }
        }
    }

    private var singleSelectView: some View {

        Picker(
            "Select",
            selection: singleSelectionBinding
        ) {

            Text("Select")
                .tag("")

            ForEach(component.options ?? []) { option in

                Text(option.label)
                    .tag(option.id)
            }
        }
        .pickerStyle(.menu)
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(
            Color(
                uiColor:
                    .secondarySystemBackground
            )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(
                    viewModel.errors[component.id] == nil
                    ? Color(hex: theme?.borderColor)
                    : .red,
                    lineWidth: 1
                )
        )
    }

    private var multiSelectView: some View {

        VStack(alignment: .leading, spacing: 12) {

            ForEach(component.options ?? []) { option in

                Button {

                    toggleSelection(option.id)

                } label: {

                    HStack {

                        Image(
                            systemName:
                                selectedValues.contains(option.id)
                            ? "checkmark.square.fill"
                            : "square"
                        )

                        Text(option.label)
                            .foregroundColor(
                                Color(uiColor: .label)
                            )

                        Spacer()
                    }
                }
            }
        }
        .padding()
        .background(
            Color(
                uiColor:
                    .secondarySystemBackground
            )
        )
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(
                    viewModel.errors[component.id] == nil
                    ? Color(hex: theme?.borderColor)
                    : .red,
                    lineWidth: 1
                )
        )
    }

    private var singleSelectionBinding: Binding<String> {

        Binding<String>(

            get: {

                if case .singleSelect(let value) =
                    viewModel.values[component.id] {

                    return value
                }

                return ""
            },

            set: { newValue in

                viewModel.values[component.id] =
                    .singleSelect(newValue)
            }
        )
    }

    private var selectedValues: [String] {

        if case .multiSelect(let values) =
            viewModel.values[component.id] {

            return values
        }

        return []
    }

    private func toggleSelection(_ id: String) {

        var current = selectedValues

        if current.contains(id) {

            current.removeAll(where: { $0 == id })

        } else {

            current.append(id)
        }

        viewModel.values[component.id] =
            .multiSelect(current)
    }
}
