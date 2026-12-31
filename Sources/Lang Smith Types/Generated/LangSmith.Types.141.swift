public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkExportRunMetadata: Hashable, Sendable, JSON.Coded {
        public var prefix: String
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var executionBackend: LangSmith.BulkExportRunMetadata.ExecutionBackend?
        public var result: LangSmith.BulkExportRunProgress?

        public init(
            prefix: String,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            executionBackend: LangSmith.BulkExportRunMetadata.ExecutionBackend? = nil,
            result: LangSmith.BulkExportRunProgress? = nil
        ) {
            self.prefix = prefix
            self.startTime = startTime
            self.endTime = endTime
            self.executionBackend = executionBackend
            self.result = result
        }
    }
}

extension LangSmith.BulkExportRunMetadata.ExecutionBackend {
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

extension LangSmith.BulkExportRunMetadata {
    public enum ExecutionBackend: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clickhouse
        case smithdb
        case other(String)
    }
}
