public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListingRunMetadata: Hashable, Sendable, JSON.Coded {
        public var prefix: String
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var executionBackend: LangSmith.ListingRunMetadata.ExecutionBackend?
        public var result: LangSmith.ListingRunProgress?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            prefix: String,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            executionBackend: LangSmith.ListingRunMetadata.ExecutionBackend? = nil,
            result: LangSmith.ListingRunProgress? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.prefix = prefix
            self.endTime = endTime
            self.executionBackend = executionBackend
            self.result = result
            self.startTime = startTime
        }
    }
}

extension LangSmith.ListingRunMetadata.ExecutionBackend {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clickhouse": .clickhouse
            case "smithdb": .smithdb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clickhouse: "clickhouse"
        case .smithdb: "smithdb"
        case .other(let value): value
        }
    }
}

extension LangSmith.ListingRunMetadata {
    public enum ExecutionBackend: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clickhouse
        case smithdb
        case other(String)
    }
}
