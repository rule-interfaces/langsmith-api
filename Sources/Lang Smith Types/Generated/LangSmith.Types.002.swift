public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRunClusteringJobResponse: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var status: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var clusters: [LangSmith.RunCluster]
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: JSON?
        public var shape: [String: Int64]?
        public var error: String?
        public var configId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var report: LangSmith.InsightsSummary?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            status: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            clusters: [LangSmith.RunCluster],
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: JSON? = nil,
            shape: [String: Int64]? = nil,
            error: String? = nil,
            configId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            report: LangSmith.InsightsSummary? = nil
        ) {
            self.id = id
            self.name = name
            self.status = status
            self.createdAt = createdAt
            self.clusters = clusters
            self.startTime = startTime
            self.endTime = endTime
            self.metadata = metadata
            self.shape = shape
            self.error = error
            self.configId = configId
            self.report = report
        }
    }
}
