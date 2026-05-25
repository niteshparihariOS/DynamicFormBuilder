//
//  DynamicCheckboxView.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import SwiftUI

struct DynamicCheckboxView: View {

    let component: CheckboxComponent

    @ObservedObject var viewModel: DynamicFormViewModel

    let theme: Theme?

    var body: some View {

        VStack(alignment: .leading, spacing: 8) {

            Button {

                binding.wrappedValue.toggle()

            } label: {

                HStack(alignment: .top, spacing: 12) {

                    Image(
                        systemName:
                            binding.wrappedValue
                        ? "checkmark.square.fill"
                        : "square"
                    )

                    labelView

                    Spacer()
                }
            }

            if let error = viewModel.errors[component.id] {

                Text(error)
                    .font(.caption)
                    .foregroundColor(.red)
            }
        }
    }

    @ViewBuilder
    private var labelView: some View {

        if let metadata = component.metadata,
           !metadata.isEmpty {

            clickableText(metadata)

        } else {

            Text(component.label ?? "")
                .foregroundColor(
                    Color(uiColor: .label)
                )
        }
    }

    private func clickableText(
        _ metadata: [String: String]
    ) -> Text {

        let fullText = component.label ?? ""

        var result = Text("")

        var remainingText = fullText

        for (key, _) in metadata {

            if let range = remainingText.range(of: key) {

                let prefix = String(
                    remainingText[..<range.lowerBound]
                )

                result = result +
                    Text(prefix)
                    .foregroundColor(
                        Color(uiColor: .label)
                    )

                result = result +
                    Text(key)
                    .foregroundColor(
                        Color(
                            hex:
                                component.clickableTextColor
                        )
                    )
                    .underline()

                remainingText = String(
                    remainingText[range.upperBound...]
                )
            }
        }

        result = result +
            Text(remainingText)
            .foregroundColor(
                Color(uiColor: .label)
            )

        return result
    }

    private var binding: Binding<Bool> {

        Binding<Bool>(

            get: {

                if case .bool(let value) =
                    viewModel.values[component.id] {

                    return value
                }

                return false
            },

            set: { newValue in

                viewModel.values[component.id] =
                    .bool(newValue)
            }
        )
    }
}
