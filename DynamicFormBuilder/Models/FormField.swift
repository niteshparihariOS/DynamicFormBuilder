//
//  FormField.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import Foundation

enum FormField: Identifiable {

    case text(TextFieldComponent)

    case dropdown(DropdownComponent)

    case toggle(ToggleComponent)

    case checkbox(CheckboxComponent)

    var id: String {

        switch self {

        case .text(let field):
            return field.id

        case .dropdown(let field):
            return field.id

        case .toggle(let field):
            return field.id

        case .checkbox(let field):
            return field.id
        }
    }

    var order: Int {

        switch self {

        case .text(let field):
            return field.order

        case .dropdown(let field):
            return field.order

        case .toggle(let field):
            return field.order

        case .checkbox(let field):
            return field.order
        }
    }
}
