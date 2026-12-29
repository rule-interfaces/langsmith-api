public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SqlqueryQueryResponse: Hashable, Sendable, JSON.Coded {
        public var columns: [LangSmith.SqlqueryColumn]?
        public var executionTimeMs: Double?
        public var isTruncated: Bool?
        public var rowCount: Int64?
        public var rows: [[JSON]]?
        public var truncationReason: LangSmith.SqlqueryQueryResponse.TruncationReason?
        public var warnings: [String]?

        public init(
            columns: [LangSmith.SqlqueryColumn]? = nil,
            executionTimeMs: Double? = nil,
            isTruncated: Bool? = nil,
            rowCount: Int64? = nil,
            rows: [[JSON]]? = nil,
            truncationReason: LangSmith.SqlqueryQueryResponse.TruncationReason? = nil,
            warnings: [String]? = nil
        ) {
            self.columns = columns
            self.executionTimeMs = executionTimeMs
            self.isTruncated = isTruncated
            self.rowCount = rowCount
            self.rows = rows
            self.truncationReason = truncationReason
            self.warnings = warnings
        }
    }
}

extension LangSmith.SqlqueryQueryResponse.TruncationReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "row_limit": .rowLimit
            case "size_limit": .sizeLimit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rowLimit: "row_limit"
        case .sizeLimit: "size_limit"
        case .other(let value): value
        }
    }
}

extension LangSmith.SqlqueryQueryResponse {
    public enum TruncationReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rowLimit
        case sizeLimit
        case other(String)
    }
}
