public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesStartCommandResponse: Hashable, Sendable, JSON.Coded {
        public var commandId: String
        public var created: Bool
        public var pid: Int64
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: LangSmith.SandboxesStartCommandResponse.Status
        public var exitCode: Int64?

        public init(
            commandId: String,
            created: Bool,
            pid: Int64,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: LangSmith.SandboxesStartCommandResponse.Status,
            exitCode: Int64? = nil
        ) {
            self.commandId = commandId
            self.created = created
            self.pid = pid
            self.startedAt = startedAt
            self.status = status
            self.exitCode = exitCode
        }
    }
}

extension LangSmith.SandboxesStartCommandResponse.Status {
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

extension LangSmith.SandboxesStartCommandResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case succeeded
        case failed
        case unknown
        case other(String)
    }
}
