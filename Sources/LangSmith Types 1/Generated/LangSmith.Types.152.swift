public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuesLinearContext: Hashable, Sendable, JSON.Coded {
        public var githubPrUrls: [String]?
        public var workflowState: String?

        public init(githubPrUrls: [String]? = nil, workflowState: String? = nil) {
            self.githubPrUrls = githubPrUrls
            self.workflowState = workflowState
        }
    }
}
