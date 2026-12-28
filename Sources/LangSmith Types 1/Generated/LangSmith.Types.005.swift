public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake)
    public struct FetchClusteringJobRunsResult: Hashable, Sendable, JSON.Coded {
        public var runs: [JSON]
        public var offset: Int64?

        public init(runs: [JSON], offset: Int64? = nil) {
            self.runs = runs
            self.offset = offset
        }
    }
}

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateRunClusteringJobResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var status: String
        public var error: String?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, status: String, error: String? = nil) {
            self.id = id
            self.name = name
            self.status = status
            self.error = error
        }
    }
}
