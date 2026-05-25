//
//  Theme.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import Foundation

struct Theme: Decodable {

    let backgroundColor: String?
    let textColor: String?
    let borderColor: String?
    let errorColor: String?

    enum CodingKeys: String, CodingKey {

        case backgroundColor = "background_color"
        case textColor = "text_color"
        case borderColor = "border_color"
        case errorColor = "error_color"
    }
}
