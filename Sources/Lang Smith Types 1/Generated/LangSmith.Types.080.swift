public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExamplesMetadataOperation: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var operation: LangSmith.ExamplesMetadataOperation.Operation
        public var value: JSON?
        public var values: [String]?

        public init(key: String, operation: LangSmith.ExamplesMetadataOperation.Operation, value: JSON? = nil, values: [String]? = nil) {
            self.key = key
            self.operation = operation
            self.value = value
            self.values = values
        }
    }
}

extension LangSmith.ExamplesMetadataOperation.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SET": .set
            case "ARRAY_ADD": .arrayAdd
            case "ARRAY_REMOVE": .arrayRemove
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .set: "SET"
        case .arrayAdd: "ARRAY_ADD"
        case .arrayRemove: "ARRAY_REMOVE"
        case .other(let value): value
        }
    }
}

extension LangSmith.ExamplesMetadataOperation {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case set
        case arrayAdd
        case arrayRemove
        case other(String)
    }
}
