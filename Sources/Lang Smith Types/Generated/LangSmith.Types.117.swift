public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiNetworkHistoryQueryResponse: Hashable, Sendable, JSON.Coded {
        public var coverage: LangSmith.SandboxapiNetworkCoverage?
        public var items: [LangSmith.SandboxapiNetworkActivity]?
        public var nextCursor: String?
        public var snapshotAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var tailCursor: String?
        public var tailOverflow: Bool?

        public init(
            coverage: LangSmith.SandboxapiNetworkCoverage? = nil,
            items: [LangSmith.SandboxapiNetworkActivity]? = nil,
            nextCursor: String? = nil,
            snapshotAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            tailCursor: String? = nil,
            tailOverflow: Bool? = nil
        ) {
            self.coverage = coverage
            self.items = items
            self.nextCursor = nextCursor
            self.snapshotAt = snapshotAt
            self.tailCursor = tailCursor
            self.tailOverflow = tailOverflow
        }
    }
}
