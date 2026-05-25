//
//  SafeField.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import Foundation

struct SafeField: Decodable {

    let field: FormField?

    init(from decoder: Decoder) throws {

        do {

            let container = try decoder.container(keyedBy: CodingKeys.self)

            let type = try container.decode(FieldType.self, forKey: .type)

            switch type {

            case .text:

                let value = try TextFieldComponent(from: decoder)

                field = .text(value)

            case .dropdown:

                let value = try DropdownComponent(from: decoder)

                field = .dropdown(value)

            case .toggle:

                let value = try ToggleComponent(from: decoder)

                field = .toggle(value)

            case .checkbox:

                let value = try CheckboxComponent(from: decoder)

                field = .checkbox(value)
            }

        } catch {

            print("Unsupported or malformed field:", error)

            field = nil
        }
    }

    enum CodingKeys: String, CodingKey {

        case type
    }
}
