public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetClusteringJobConfigsResponse: Hashable, Sendable, JSON.Coded {
        public var configs: [LangSmith.ClusteringJobConfigResponse]

        public init(configs: [LangSmith.ClusteringJobConfigResponse]) {
            self.configs = configs
        }
    }
}
