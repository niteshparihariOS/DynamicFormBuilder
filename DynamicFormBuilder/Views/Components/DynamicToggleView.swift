//
//  DynamicToggleView.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import SwiftUI

struct DynamicToggleView: View {

    let component: ToggleComponent

    @ObservedObject var viewModel: DynamicFormViewModel

    let theme: Theme?

    var body: some View {

        Toggle(
            component.label ?? "",
            isOn: binding
        )
        .tint(
            Color(hex: theme?.borderColor)
        )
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
