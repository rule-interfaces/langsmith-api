public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadsThread: Hashable, Sendable, JSON.Coded {
        public var agentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadata: JSON?
        public var sandbox: LangSmith.ThreadsSandboxRef?
        public var status: LangSmith.ThreadsThread.Status?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            agentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadata: JSON? = nil,
            sandbox: LangSmith.ThreadsSandboxRef? = nil,
            status: LangSmith.ThreadsThread.Status? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.agentId = agentId
            self.createdAt = createdAt
            self.id = id
            self.metadata = metadata
            self.sandbox = sandbox
            self.status = status
            self.updatedAt = updatedAt
        }
    }
}

extension LangSmith.ThreadsThread.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "idle": .idle
            case "busy": .busy
            case "interrupted": .interrupted
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .idle: "idle"
        case .busy: "busy"
        case .interrupted: "interrupted"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension LangSmith.ThreadsThread {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case idle
        case busy
        case interrupted
        case error
        case other(String)
    }
}
