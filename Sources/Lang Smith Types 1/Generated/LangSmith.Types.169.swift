public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentsAgentDisplay: Hashable, Sendable, JSON.Coded {
        public var icon: String?
        public var iconColor: String?

        public init(icon: String? = nil, iconColor: String? = nil) {
            self.icon = icon
            self.iconColor = iconColor
        }
    }
}
