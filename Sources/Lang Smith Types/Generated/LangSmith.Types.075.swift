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
    public struct LangchainComSmithFleetAgentsAgent: Hashable, Sendable, JSON.Coded {
        public var accessLevel: LangSmith.LangchainComSmithFleetAgentsAgent.AccessLevel?
        public var archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var backend: LangSmith.AgentsAgentBackend?
        public var canManage: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var display: LangSmith.AgentsAgentDisplay?
        public var extras: JSON?
        public var files: [String: LangSmith.AgentsFileEntry]?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var instructions: String?
        public var isOwner: Bool?
        public var locked: Bool?
        public var lockedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lockedBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var lockedByApiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var model: LangSmith.AgentsAgentModel?
        public var name: String?
        public var options: LangSmith.AgentsAgentOptions?
        public var owner: LangSmith.UsersUserRef?
        public var ownerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var permissions: LangSmith.AgentsAgentPermissions?
        public var registry: LangSmith.AgentsAgentRegistry?
        public var revision: String?
        public var subagents: [LangSmith.AgentsSubagentSpec]?
        public var systemPrompt: String?
        public var tools: LangSmith.AgentsToolsConfig?
        public var tracing: LangSmith.AgentsAgentTracing?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        @inline(never)
        public init(
            accessLevel: LangSmith.LangchainComSmithFleetAgentsAgent.AccessLevel? = nil,
            archivedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            backend: LangSmith.AgentsAgentBackend? = nil,
            canManage: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            display: LangSmith.AgentsAgentDisplay? = nil,
            extras: JSON? = nil,
            files: [String: LangSmith.AgentsFileEntry]? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            instructions: String? = nil,
            isOwner: Bool? = nil,
            locked: Bool? = nil,
            lockedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lockedBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            lockedByApiKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            model: LangSmith.AgentsAgentModel? = nil,
            name: String? = nil,
            options: LangSmith.AgentsAgentOptions? = nil,
            owner: LangSmith.UsersUserRef? = nil,
            ownerId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            permissions: LangSmith.AgentsAgentPermissions? = nil,
            registry: LangSmith.AgentsAgentRegistry? = nil,
            revision: String? = nil,
            subagents: [LangSmith.AgentsSubagentSpec]? = nil,
            systemPrompt: String? = nil,
            tools: LangSmith.AgentsToolsConfig? = nil,
            tracing: LangSmith.AgentsAgentTracing? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accessLevel = accessLevel
            self.archivedAt = archivedAt
            self.backend = backend
            self.canManage = canManage
            self.createdAt = createdAt
            self.description = description
            self.display = display
            self.extras = extras
            self.files = files
            self.id = id
            self.instructions = instructions
            self.isOwner = isOwner
            self.locked = locked
            self.lockedAt = lockedAt
            self.lockedBy = lockedBy
            self.lockedByApiKeyId = lockedByApiKeyId
            self.model = model
            self.name = name
            self.options = options
            self.owner = owner
            self.ownerId = ownerId
            self.permissions = permissions
            self.registry = registry
            self.revision = revision
            self.subagents = subagents
            self.systemPrompt = systemPrompt
            self.tools = tools
            self.tracing = tracing
            self.updatedAt = updatedAt
        }
    }
}

extension LangSmith.LangchainComSmithFleetAgentsAgent.AccessLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "read": .read
            case "run": .run
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .read: "read"
        case .run: "run"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension LangSmith.LangchainComSmithFleetAgentsAgent {
    public enum AccessLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case read
        case run
        case write
        case other(String)
    }
}
