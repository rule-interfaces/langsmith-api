public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryAISearchParseResponse: Hashable, Sendable, JSON.Coded {
        public var clarification: LangSmith.QueryAISearchClarification?
        public var filter: String?
        public var maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scope: LangSmith.QueryAISearchParseResponse.Scope?
        public var semFilter: String?
        public var threadFilter: String?
        public var traceFilter: String?
        public var treeFilter: String?

        public init(
            clarification: LangSmith.QueryAISearchClarification? = nil,
            filter: String? = nil,
            maxStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            minStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scope: LangSmith.QueryAISearchParseResponse.Scope? = nil,
            semFilter: String? = nil,
            threadFilter: String? = nil,
            traceFilter: String? = nil,
            treeFilter: String? = nil
        ) {
            self.clarification = clarification
            self.filter = filter
            self.maxStartTime = maxStartTime
            self.minStartTime = minStartTime
            self.scope = scope
            self.semFilter = semFilter
            self.threadFilter = threadFilter
            self.traceFilter = traceFilter
            self.treeFilter = treeFilter
        }
    }
}

extension LangSmith.QueryAISearchParseResponse.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "runs": .runs
            case "traces": .traces
            case "threads": .threads
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .runs: "runs"
        case .traces: "traces"
        case .threads: "threads"
        case .other(let value): value
        }
    }
}

extension LangSmith.QueryAISearchParseResponse {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case runs
        case traces
        case threads
        case other(String)
    }
}
