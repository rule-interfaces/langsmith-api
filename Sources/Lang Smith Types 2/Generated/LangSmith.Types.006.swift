public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantStats: Hashable, Sendable, JSON.Coded {
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var datasetCount: Int64
        public var tracerSessionCount: Int64
        public var repoCount: Int64
        public var annotationQueueCount: Int64
        public var deploymentCount: Int64
        public var dashboardsCount: Int64
        public var evaluatorCount: Int64
        public var customAppCount: Int64

        public init(
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            datasetCount: Int64,
            tracerSessionCount: Int64,
            repoCount: Int64,
            annotationQueueCount: Int64,
            deploymentCount: Int64,
            dashboardsCount: Int64,
            evaluatorCount: Int64,
            customAppCount: Int64
        ) {
            self.tenantId = tenantId
            self.datasetCount = datasetCount
            self.tracerSessionCount = tracerSessionCount
            self.repoCount = repoCount
            self.annotationQueueCount = annotationQueueCount
            self.deploymentCount = deploymentCount
            self.dashboardsCount = dashboardsCount
            self.evaluatorCount = evaluatorCount
            self.customAppCount = customAppCount
        }
    }
}
