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
    public struct ThreadsThreadDetail: Hashable, Sendable, JSON.Coded {
        public var agent: LangSmith.ThreadsThreadAgent?
        public var agentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var config: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var error: JSON?
        public var hasInterrupts: Bool?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var interrupts: JSON?
        public var metadata: JSON?
        public var sandbox: LangSmith.ThreadsSandboxRef?
        public var stateTooLarge: Bool?
        public var stateUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: LangSmith.ThreadsThreadDetail.Status?
        public var threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var title: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var values: JSON?

        public init(
            agent: LangSmith.ThreadsThreadAgent? = nil,
            agentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            config: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            error: JSON? = nil,
            hasInterrupts: Bool? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            interrupts: JSON? = nil,
            metadata: JSON? = nil,
            sandbox: LangSmith.ThreadsSandboxRef? = nil,
            stateTooLarge: Bool? = nil,
            stateUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: LangSmith.ThreadsThreadDetail.Status? = nil,
            threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            title: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            values: JSON? = nil
        ) {
            self.agent = agent
            self.agentId = agentId
            self.config = config
            self.createdAt = createdAt
            self.error = error
            self.hasInterrupts = hasInterrupts
            self.id = id
            self.interrupts = interrupts
            self.metadata = metadata
            self.sandbox = sandbox
            self.stateTooLarge = stateTooLarge
            self.stateUpdatedAt = stateUpdatedAt
            self.status = status
            self.threadId = threadId
            self.title = title
            self.updatedAt = updatedAt
            self.values = values
        }
    }
}

extension LangSmith.ThreadsThreadDetail.Status {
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

extension LangSmith.ThreadsThreadDetail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case idle
        case busy
        case interrupted
        case error
        case other(String)
    }
}
