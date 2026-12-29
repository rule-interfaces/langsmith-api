public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HubEnvironmentsHubEnvironmentsModel: Hashable, Sendable, JSON.Coded {
        public var environments: [LangSmith.HubEnvironmentsEnvironmentEntry]?
        public var id: String?

        public init(environments: [LangSmith.HubEnvironmentsEnvironmentEntry]? = nil, id: String? = nil) {
            self.environments = environments
            self.id = id
        }
    }
}
