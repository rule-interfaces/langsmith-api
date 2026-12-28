public import JSON
public import JSON_Macros
public import LangSmith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesListViewsResponse: Hashable, Sendable, JSON.Coded {
        public var views: [LangSmith.IssuesViewedIssue]?

        public init(views: [LangSmith.IssuesViewedIssue]? = nil) {
            self.views = views
        }
    }
}
