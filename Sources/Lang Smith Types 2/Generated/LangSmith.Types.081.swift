public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpVendorsArcadeAccountResponseList: Hashable, Sendable, JSON.Coded {
        public var organizations: [LangSmith.McpVendorsArcadeAccountOrg]?
        public var projects: [LangSmith.McpVendorsArcadeAccountProject]?

        public init(organizations: [LangSmith.McpVendorsArcadeAccountOrg]? = nil, projects: [LangSmith.McpVendorsArcadeAccountProject]? = nil) {
            self.organizations = organizations
            self.projects = projects
        }
    }
}
