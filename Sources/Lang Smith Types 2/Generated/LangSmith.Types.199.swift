public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SqlqueryColumn: Hashable, Sendable, JSON.Coded {
        public var dataType: LangSmith.SqlqueryColumn.DataType?
        public var name: String?

        public init(dataType: LangSmith.SqlqueryColumn.DataType? = nil, name: String? = nil) {
            self.dataType = dataType
            self.name = name
        }
    }
}

extension LangSmith.SqlqueryColumn.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "uuid": .uuid
            case "string": .string
            case "integer": .integer
            case "float": .float
            case "boolean": .boolean
            case "timestamp": .timestamp
            case "date": .date
            case "binary": .binary
            case "list": .list
            case "object": .object
            case "null": .null
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .uuid: "uuid"
        case .string: "string"
        case .integer: "integer"
        case .float: "float"
        case .boolean: "boolean"
        case .timestamp: "timestamp"
        case .date: "date"
        case .binary: "binary"
        case .list: "list"
        case .object: "object"
        case .null: "null"
        case .other(let value): value
        }
    }
}

extension LangSmith.SqlqueryColumn {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uuid
        case string
        case integer
        case float
        case boolean
        case timestamp
        case date
        case binary
        case list
        case object
        case null
        case other(String)
    }
}
