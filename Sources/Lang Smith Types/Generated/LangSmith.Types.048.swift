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
    public struct AgentplatformAgent: Hashable, Sendable, JSON.Coded {
        public var agentType: LangSmith.AgentplatformAgent.AgentType
        public var agentUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var environments: [LangSmith.AgentplatformAgentEnvironment]
        public var id: String
        public var name: String
        public var sourceType: LangSmith.AgentplatformAgent.SourceType
        public var avatarUrl: String?
        public var owner: String?
        public var ownerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            agentType: LangSmith.AgentplatformAgent.AgentType,
            agentUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            environments: [LangSmith.AgentplatformAgentEnvironment],
            id: String,
            name: String,
            sourceType: LangSmith.AgentplatformAgent.SourceType,
            avatarUrl: String? = nil,
            owner: String? = nil,
            ownerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.agentType = agentType
            self.agentUuid = agentUuid
            self.createdAt = createdAt
            self.environments = environments
            self.id = id
            self.name = name
            self.sourceType = sourceType
            self.avatarUrl = avatarUrl
            self.owner = owner
            self.ownerId = ownerId
            self.tagKeyId = tagKeyId
            self.tagValueId = tagValueId
        }
    }
}

extension LangSmith.AgentplatformAgent.AgentType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CUSTOM": .custom
            case "CODING": .coding
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "CUSTOM"
        case .coding: "CODING"
        case .other(let value): value
        }
    }
}

extension LangSmith.AgentplatformAgent.SourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LSD": .lsd
            case "MDA": .mda
            case "EXTERNAL": .external
            case "FLEET": .fleet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lsd: "LSD"
        case .mda: "MDA"
        case .external: "EXTERNAL"
        case .fleet: "FLEET"
        case .other(let value): value
        }
    }
}

extension LangSmith.AgentplatformAgent {
    public enum AgentType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case coding
        case other(String)
    }
}

extension LangSmith.AgentplatformAgent {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lsd
        case mda
        case external
        case fleet
        case other(String)
    }
}
