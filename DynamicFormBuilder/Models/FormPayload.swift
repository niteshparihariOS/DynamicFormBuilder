//
//  FormPayload.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import Foundation

struct FormPayload: Decodable {

    let theme: Theme?

    let formTitle: String?

    let fields: [SafeField]

    enum CodingKeys: String, CodingKey {

        case theme

        case formTitle = "form_title"

        case fields
    }
}
