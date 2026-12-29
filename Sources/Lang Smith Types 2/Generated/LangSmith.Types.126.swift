public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiCommandHistoryFilters: Hashable, Sendable, JSON.Coded {
        public var searchContains: String?
        public var startedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: [LangSmith.SandboxapiCommandHistoryFilters.Status]?
        public var transport: [LangSmith.SandboxapiCommandHistoryFilters.Transport]?

        public init(
            searchContains: String? = nil,
            startedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: [LangSmith.SandboxapiCommandHistoryFilters.Status]? = nil,
            transport: [LangSmith.SandboxapiCommandHistoryFilters.Transport]? = nil
        ) {
            self.searchContains = searchContains
            self.startedAfter = startedAfter
            self.startedBefore = startedBefore
            self.status = status
            self.transport = transport
        }
    }
}

extension LangSmith.SandboxapiCommandHistoryFilters.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "RUNNING": .running
            case "SUCCEEDED": .succeeded
            case "FAILED": .failed
            case "UNKNOWN": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "RUNNING"
        case .succeeded: "SUCCEEDED"
        case .failed: "FAILED"
        case .unknown: "UNKNOWN"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxapiCommandHistoryFilters.Transport {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HTTP": .http
            case "SSE": .sse
            case "WEBSOCKET": .websocket
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "HTTP"
        case .sse: "SSE"
        case .websocket: "WEBSOCKET"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxapiCommandHistoryFilters {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case succeeded
        case failed
        case unknown
        case other(String)
    }
}

extension LangSmith.SandboxapiCommandHistoryFilters {
    public enum Transport: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case sse
        case websocket
        case other(String)
    }
}
