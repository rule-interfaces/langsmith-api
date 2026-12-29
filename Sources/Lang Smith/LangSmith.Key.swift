public import IETF_RFC_9110
public import Lang_Smith_Types

extension LangSmith {
    @frozen public struct Key: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension LangSmith.Key: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension LangSmith.Key: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension LangSmith.Key {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "x-api-key") }
}
