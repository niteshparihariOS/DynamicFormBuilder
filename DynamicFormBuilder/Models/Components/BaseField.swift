//
//  BaseField.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import Foundation

protocol BaseField {

    var id: String { get }

    var order: Int { get }

    var type: FieldType { get }

    var label: String? { get }

    var required: Bool? { get }
}
