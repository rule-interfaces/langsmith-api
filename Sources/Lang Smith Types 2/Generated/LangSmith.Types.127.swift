public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiCommandHistory: Hashable, Sendable, JSON.Coded {
        public var command: String?
        public var durationMs: Int64?
        public var exitCode: Int64?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var isCommandTruncated: Bool?
        public var isPty: Bool?
        public var matchSources: [LangSmith.SandboxapiCommandHistory.MatchSources]?
        public var outputCapture: LangSmith.SandboxapiCommandHistory.OutputCapture?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: LangSmith.SandboxapiCommandHistory.Status?
        public var stderrSizeBytes: Int64?
        public var stderrTruncatedBytes: Int64?
        public var stdoutSizeBytes: Int64?
        public var stdoutTruncatedBytes: Int64?
        public var transport: LangSmith.SandboxapiCommandHistory.Transport?

        public init(
            command: String? = nil,
            durationMs: Int64? = nil,
            exitCode: Int64? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            isCommandTruncated: Bool? = nil,
            isPty: Bool? = nil,
            matchSources: [LangSmith.SandboxapiCommandHistory.MatchSources]? = nil,
            outputCapture: LangSmith.SandboxapiCommandHistory.OutputCapture? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: LangSmith.SandboxapiCommandHistory.Status? = nil,
            stderrSizeBytes: Int64? = nil,
            stderrTruncatedBytes: Int64? = nil,
            stdoutSizeBytes: Int64? = nil,
            stdoutTruncatedBytes: Int64? = nil,
            transport: LangSmith.SandboxapiCommandHistory.Transport? = nil
        ) {
            self.command = command
            self.durationMs = durationMs
            self.exitCode = exitCode
            self.finishedAt = finishedAt
            self.id = id
            self.isCommandTruncated = isCommandTruncated
            self.isPty = isPty
            self.matchSources = matchSources
            self.outputCapture = outputCapture
            self.startedAt = startedAt
            self.status = status
            self.stderrSizeBytes = stderrSizeBytes
            self.stderrTruncatedBytes = stderrTruncatedBytes
            self.stdoutSizeBytes = stdoutSizeBytes
            self.stdoutTruncatedBytes = stdoutTruncatedBytes
            self.transport = transport
        }
    }
}

extension LangSmith.SandboxapiCommandHistory.MatchSources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMMAND": .command
            case "STDOUT": .stdout
            case "STDERR": .stderr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .command: "COMMAND"
        case .stdout: "STDOUT"
        case .stderr: "STDERR"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxapiCommandHistory.OutputCapture {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NOT_CAPTURED": .notCaptured
            case "PARTIAL": .partial
            case "COMPLETE": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notCaptured: "NOT_CAPTURED"
        case .partial: "PARTIAL"
        case .complete: "COMPLETE"
        case .other(let value): value
        }
    }
}

extension LangSmith.SandboxapiCommandHistory.Status {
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

extension LangSmith.SandboxapiCommandHistory.Transport {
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

extension LangSmith.SandboxapiCommandHistory {
    public enum MatchSources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case command
        case stdout
        case stderr
        case other(String)
    }
}

extension LangSmith.SandboxapiCommandHistory {
    public enum OutputCapture: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notCaptured
        case partial
        case complete
        case other(String)
    }
}

extension LangSmith.SandboxapiCommandHistory {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case succeeded
        case failed
        case unknown
        case other(String)
    }
}

extension LangSmith.SandboxapiCommandHistory {
    public enum Transport: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case sse
        case websocket
        case other(String)
    }
}
