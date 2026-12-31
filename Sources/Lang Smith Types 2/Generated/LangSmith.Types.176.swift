public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentsAgentRegistry: Hashable, Sendable, JSON.Coded {
        public var environments: [LangSmith.AgentsAgentRegistryEnvironment]?
        public var id: String?
        public var name: String?
        public var sourceType: LangSmith.AgentsAgentRegistry.SourceType?
        public var tagKeyId: String?
        public var tagValueId: String?

        public init(
            environments: [LangSmith.AgentsAgentRegistryEnvironment]? = nil,
            id: String? = nil,
            name: String? = nil,
            sourceType: LangSmith.AgentsAgentRegistry.SourceType? = nil,
            tagKeyId: String? = nil,
            tagValueId: String? = nil
        ) {
            self.environments = environments
            self.id = id
            self.name = name
            self.sourceType = sourceType
            self.tagKeyId = tagKeyId
            self.tagValueId = tagValueId
        }
    }
}

extension LangSmith.AgentsAgentRegistry.SourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "lsd": .lsd
            case "mda": .mda
            case "external": .external
            case "fleet": .fleet
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lsd: "lsd"
        case .mda: "mda"
        case .external: "external"
        case .fleet: "fleet"
        case .other(let value): value
        }
    }
}

extension LangSmith.AgentsAgentRegistry {
    public enum SourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lsd
        case mda
        case external
        case fleet
        case other(String)
    }
}
