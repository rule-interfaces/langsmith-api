public import IETF_RFC_9110
public import Lang_Smith_Types

extension LangSmith.Workspace {
    @frozen public struct ID: RawRepresentable, Hashable, Sendable {
        public let rawValue: String

        public init(rawValue: String) {
            self.rawValue = rawValue
        }
    }
}

extension LangSmith.Workspace.ID: ExpressibleByStringLiteral {
    public init(stringLiteral value: String) {
        self.init(rawValue: value)
    }
}

extension LangSmith.Workspace.ID: LosslessStringConvertible {
    public init(_ description: String) {
        self.init(rawValue: description)
    }

    public var description: String { rawValue }
}

extension LangSmith.Workspace.ID {
    public static var field: IETF.RFC.`9110`.Field.Name { .init(unchecked: "x-tenant-id") }
}
