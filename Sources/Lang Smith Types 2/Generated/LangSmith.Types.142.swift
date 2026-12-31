public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InsightsSummary: Hashable, Sendable, JSON.Coded {
        public var keyPoints: [String]?
        public var title: String?
        public var highlightedTraces: [LangSmith.HighlightedRun]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(keyPoints: [String]? = nil, title: String? = nil, highlightedTraces: [LangSmith.HighlightedRun]? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.keyPoints = keyPoints
            self.title = title
            self.highlightedTraces = highlightedTraces
            self.createdAt = createdAt
        }
    }
}
