//
//  FormValue.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import Foundation

enum FormValue {

    case text(String)

    case bool(Bool)

    case singleSelect(String)

    case multiSelect([String])
}
