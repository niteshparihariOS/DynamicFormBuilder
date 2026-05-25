//
//  TextFieldComponent.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import Foundation

struct TextFieldComponent: Decodable, BaseField {

    let id: String

    let order: Int

    let type: FieldType

    let subtype: TextSubtype?

    let label: String?

    let placeholder: String?

    let maxLength: Int?

    let errorMessage: String?

    let regex: String?

    let required: Bool?

    enum CodingKeys: String, CodingKey {

        case id

        case order

        case type

        case subtype

        case label

        case placeholder

        case maxLength = "max_length"

        case errorMessage = "error_message"

        case regex

        case required
    }
}
