//
//  CheckboxComponent.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import Foundation

struct CheckboxComponent: Decodable, BaseField {

    let id: String

    let order: Int

    let type: FieldType

    let label: String?

    let required: Bool?

    let metadata: [String: String]?

    let clickableTextColor: String?

    enum CodingKeys: String, CodingKey {

        case id
        case order
        case type
        case label
        case required
        case metadata

        case clickableTextColor = "clickable_text_color"
    }
}
