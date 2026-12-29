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
    public struct ThreadsThreadSummary: Hashable, Sendable, JSON.Coded {
        public var agent: LangSmith.ThreadsThreadAgent?
        public var agentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hasInterrupts: Bool?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lastMessage: LangSmith.ThreadsThreadMessagePreview?
        public var metadata: JSON?
        public var stateUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: LangSmith.ThreadsThreadSummary.Status?
        public var title: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            agent: LangSmith.ThreadsThreadAgent? = nil,
            agentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hasInterrupts: Bool? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lastMessage: LangSmith.ThreadsThreadMessagePreview? = nil,
            metadata: JSON? = nil,
            stateUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: LangSmith.ThreadsThreadSummary.Status? = nil,
            title: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.agent = agent
            self.agentId = agentId
            self.createdAt = createdAt
            self.hasInterrupts = hasInterrupts
            self.id = id
            self.lastMessage = lastMessage
            self.metadata = metadata
            self.stateUpdatedAt = stateUpdatedAt
            self.status = status
            self.title = title
            self.updatedAt = updatedAt
        }
    }
}

extension LangSmith.ThreadsThreadSummary.Status {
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

extension LangSmith.ThreadsThreadSummary {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case idle
        case busy
        case interrupted
        case error
        case other(String)
    }
}
