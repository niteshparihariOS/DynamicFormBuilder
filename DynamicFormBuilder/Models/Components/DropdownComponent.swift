//
//  DropdownComponent.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import Foundation

struct DropdownComponent: Decodable, BaseField {

    let id: String

    let order: Int

    let type: FieldType

    let label: String?

    let allowMultiple: Bool?

    let defaultValues: [String]?

    let required: Bool?

    let options: [DropdownOption]?

    enum CodingKeys: String, CodingKey {

        case id
        case order
        case type
        case label

        case allowMultiple = "allow_multiple"

        case defaultValues = "default_values"

        case required
        case options
    }
}
