//
//  ToggleComponent.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import Foundation

struct ToggleComponent: Decodable, BaseField {

    let id: String

    let order: Int

    let type: FieldType

    let label: String?

    let required: Bool?
}
