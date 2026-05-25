//
//  ContentView.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel =
        DynamicFormViewModel()

    var body: some View {

        NavigationView {

            ScrollView {

                VStack(alignment: .leading, spacing: 24) {

                    Text(
                        viewModel.payload?.formTitle ?? ""
                    )
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(
                        Color(uiColor: .label)
                    )

                    ForEach(viewModel.fields) { field in

                        renderField(field)
                    }

                    Button {

                        hideKeyboard()

                        viewModel.submitForm()

                    } label: {

                        Text("Save")
                            .fontWeight(.semibold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundColor(.white)
                            .cornerRadius(14)
                    }
                    .padding(.top, 12)
                }
                .padding()
            }
            .background(
                Color(
                    uiColor:
                        .systemBackground
                )
                .ignoresSafeArea()
            )
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {

                ToolbarItemGroup(
                    placement: .keyboard
                ) {

                    Spacer()

                    Button("Done") {

                        hideKeyboard()
                    }
                }
            }
        }
        .alert(
            "Form Submitted",
            isPresented: $viewModel.showSuccessAlert
        ) {

            Button("OK") { }

        } message: {

            Text(
                "Validation passed successfully."
            )
        }
    }

    @ViewBuilder
    private func renderField(
        _ field: FormField
    ) -> some View {

        switch field {

        case .text(let component):

            DynamicTextFieldWrapper(
                component: component,
                viewModel: viewModel,
                theme: viewModel.payload?.theme
            )

        case .dropdown(let component):

            DynamicDropdownView(
                component: component,
                viewModel: viewModel,
                theme: viewModel.payload?.theme
            )

        case .toggle(let component):

            DynamicToggleView(
                component: component,
                viewModel: viewModel,
                theme: viewModel.payload?.theme
            )

        case .checkbox(let component):

            DynamicCheckboxView(
                component: component,
                viewModel: viewModel,
                theme: viewModel.payload?.theme
            )
        }
    }

    private func hideKeyboard() {

        UIApplication.shared.sendAction(
            #selector(UIResponder.resignFirstResponder),
            to: nil,
            from: nil,
            for: nil
        )
    }
}
#Preview {
    ContentView()
}
