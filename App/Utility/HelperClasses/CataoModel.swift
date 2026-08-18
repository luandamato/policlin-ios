//
//  CataoModel.swift
//  Catao
//
//  Created by Catao on 02/05/2018.
//  Copyright © 2018 Catao. All rights reserved.
//
import Foundation

struct BaseResponse: Codable, BaseResponseProtocol {
    var msgInterna, msgExterna: String?
    var codAcao: Int?
    let token: String?
    let statusVersao: Int?
    let msgExternaExibir: String?

    enum CodingKeys: String, CodingKey {
        case token
        case codAcao
        case statusVersao
        case msgExterna
        case msgInterna
        case msgExternaExibir
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        token = try container.decodeIfPresent(String.self, forKey: .token)
        codAcao = try container.decodeIfPresent(Int.self, forKey: .codAcao)
        statusVersao = try container.decodeIfPresent(Int.self, forKey: .statusVersao)
        msgExterna = try container.decodeIfPresent(String.self, forKey: .msgExterna)
        msgInterna = try container.decodeIfPresent(String.self, forKey: .msgInterna)
        msgExternaExibir = try container.decodeIfPresent(String.self, forKey: .msgExternaExibir)
    }
}

extension Encodable {

    func toDictionary() -> [String: Any]? {
        do {
            let data = try JSONEncoder().encode(self)

            guard let jsonObject = try JSONSerialization.jsonObject(
                with: data,
                options: []
            ) as? [String: Any] else {
                return nil
            }

            return removeEmptyValues(from: jsonObject)

        } catch {
            print("Erro ao converter para dicionário:", error)
            return nil
        }
    }

    private func removeEmptyValues(from dictionary: [String: Any]) -> [String: Any] {
        dictionary.compactMapValues { value in

            if value is NSNull {
                return nil
            }

            if let string = value as? String {
                return string.isEmpty ? nil : string
            }

            if let nestedDictionary = value as? [String: Any] {
                return removeEmptyValues(from: nestedDictionary)
            }

            if let array = value as? [Any] {
                return removeEmptyValues(from: array)
            }

            return value
        }
    }

    private func removeEmptyValues(from array: [Any]) -> [Any] {
        array.compactMap { value in

            if value is NSNull {
                return nil
            }

            if let string = value as? String {
                return string.isEmpty ? nil : string
            }

            if let dictionary = value as? [String: Any] {
                return removeEmptyValues(from: dictionary)
            }

            if let array = value as? [Any] {
                return removeEmptyValues(from: array)
            }

            return value
        }
    }
}

extension Decodable {
    static func from(json: String) -> Self? {
        guard let data = json.data(using: .utf8) else { return nil }
        return try? JSONDecoder().decode(Self.self, from: data)
    }
}

protocol BaseResponseProtocol {
    var codAcao: Int? { get }
    var msgExterna: String? { get }
}

extension BaseResponseProtocol {

    func getStatus() -> Int {
        return codAcao ?? -1
    }

    func getMsgExterna() -> String? {
        return msgExterna
    }
}

extension Int {
    var boolValue: Bool {
        return self != 0
    }
}

extension KeyedDecodingContainer {
    func decodeStringOrInt(forKey key: K) -> String? {
        if let intValue = try? decode(Int.self, forKey: key) {
            return String(intValue)
        }
        if let stringValue = try? decode(String.self, forKey: key) {
            return stringValue
        }
        return nil
    }
}

@propertyWrapper
struct StringOrInt: Codable {
    var wrappedValue: String?

    init() {
        wrappedValue = nil
    }

    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()

        if let intValue = try? container.decode(Int.self) {
            wrappedValue = String(intValue)
        } else if let stringValue = try? container.decode(String.self) {
            wrappedValue = stringValue
        } else {
            wrappedValue = nil
        }
    }
}

extension KeyedDecodingContainer {
    func decode(_ type: StringOrInt.Type, forKey key: Key) throws -> StringOrInt {
        return try decodeIfPresent(type, forKey: key) ?? StringOrInt()
    }
}
