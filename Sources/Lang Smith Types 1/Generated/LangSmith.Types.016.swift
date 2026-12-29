public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDashboard: Hashable, Sendable, JSON.Coded {
        public var embeddableUrl: String

        public init(embeddableUrl: String) {
            self.embeddableUrl = embeddableUrl
        }
    }
}
