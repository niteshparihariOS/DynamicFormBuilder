//
//  DynamicFormBuilderTests.swift
//  DynamicFormBuilderTests
//
//  Created by Nitesh Parihar on 25/05/26.
//

import XCTest
@testable import DynamicFormBuilder

final class DynamicFormBuilderTests: XCTestCase {

    func testJSONLoadsSuccessfully() {

        let payload = JSONLoader.loadForm()

        XCTAssertNotNil(payload)
    }

    func testFieldsParsedSuccessfully() {

        let payload = JSONLoader.loadForm()

        let fields =
            payload?.fields.compactMap { $0.field }

        XCTAssertFalse(fields?.isEmpty ?? true)
    }

    func testTextFieldParsing() {

        let payload = JSONLoader.loadForm()

        let fields =
            payload?.fields.compactMap { $0.field }

        let hasTextField = fields?.contains {

            if case .text = $0 {

                return true
            }

            return false
        }

        XCTAssertEqual(hasTextField, true)
    }

    func testDropdownParsing() {

        let payload = JSONLoader.loadForm()

        let fields =
            payload?.fields.compactMap { $0.field }

        let hasDropdown = fields?.contains {

            if case .dropdown = $0 {

                return true
            }

            return false
        }

        XCTAssertEqual(hasDropdown, true)
    }

    func testUnsupportedFieldDoesNotCrash() {

        let json = """
        {
          "fields": [
            {
              "id": "unknown",
              "order": 1,
              "type": "DATE_PICKER"
            }
          ]
        }
        """

        let data = json.data(using: .utf8)

        XCTAssertNoThrow(

            try JSONDecoder().decode(
                FormPayload.self,
                from: data!
            )
        )
    }
}
