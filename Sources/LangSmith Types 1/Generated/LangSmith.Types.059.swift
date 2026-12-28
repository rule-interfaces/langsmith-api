public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct McpToolsResponse: Hashable, Sendable, JSON.Coded {
        public var tools: [JSON]
        public var cached: Bool
        public var fetchedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var serverIconUrl: String?

        public init(tools: [JSON], cached: Bool, fetchedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, serverIconUrl: String? = nil) {
            self.tools = tools
            self.cached = cached
            self.fetchedAt = fetchedAt
            self.serverIconUrl = serverIconUrl
        }
    }
}
