public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetRunClusteringJobsResponse: Hashable, Sendable, JSON.Coded {
        public var clusteringJobs: [LangSmith.RunClusteringJobPydantic]

        public init(clusteringJobs: [LangSmith.RunClusteringJobPydantic]) {
            self.clusteringJobs = clusteringJobs
        }
    }
}

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRunClusteringJobResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var status: String

        public init(name: String, status: String) {
            self.name = name
            self.status = status
        }
    }
}
