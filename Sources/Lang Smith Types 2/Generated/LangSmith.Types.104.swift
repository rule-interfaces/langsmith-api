public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ThreadsUpdateThreadMetadata: Hashable, Sendable, JSON.Coded {
        public var isPinned: Bool?
        public var isTestRun: Bool?
        public var readStatus: Bool?
        public var sandboxRecreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(isPinned: Bool? = nil, isTestRun: Bool? = nil, readStatus: Bool? = nil, sandboxRecreatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.isPinned = isPinned
            self.isTestRun = isTestRun
            self.readStatus = readStatus
            self.sandboxRecreatedAt = sandboxRecreatedAt
        }
    }
}
