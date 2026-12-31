public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlertThreshold: Hashable, Sendable, JSON.Coded {
        public var kind: LangSmith.AlertThreshold.Kind
        public var value: Int64

        public init(kind: LangSmith.AlertThreshold.Kind, value: Int64) {
            self.kind = kind
            self.value = value
        }
    }
}

extension LangSmith.AlertThreshold.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PERCENT": .percent
            case "COUNT": .count
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .percent: "PERCENT"
        case .count: "COUNT"
        case .other(let value): value
        }
    }
}

extension LangSmith.AlertThreshold {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case percent
        case count
        case other(String)
    }
}
