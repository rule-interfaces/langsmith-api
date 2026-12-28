public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesViewedIssue: Hashable, Sendable, JSON.Coded {
        public var issueId: String?
        public var viewedAt: String?

        public init(issueId: String? = nil, viewedAt: String? = nil) {
            self.issueId = issueId
            self.viewedAt = viewedAt
        }
    }
}
