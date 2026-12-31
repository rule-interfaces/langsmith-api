public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatasetsV2DatasetsExperimentRunsSort: Hashable, Sendable, JSON.Coded {
        public var by: String?
        public var order: String?

        public init(by: String? = nil, order: String? = nil) {
            self.by = by
            self.order = order
        }
    }
}

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryRunURLResponse: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}
