//
//  JSONLoader.swift
//  DynamicFormBuilder
//
//  Created by Nitesh Parihar on 23/05/26.
//

import Foundation

final class JSONLoader {

    static func loadForm() -> FormPayload? {

        guard let url = Bundle.main.url(
            forResource: "form",
            withExtension: "json"
        ) else {

            print("JSON file not found")

            return nil
        }

        do {

            let data = try Data(contentsOf: url)

            let decoder = JSONDecoder()

            let payload = try decoder.decode(
                FormPayload.self,
                from: data
            )

            return payload

        } catch {

            print("Decoding Error:", error)

            return nil
        }
    }
}
