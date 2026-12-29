public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthInfoGetResponse: Hashable, Sendable, JSON.Coded {
        public var clickhouseDiskFreePct: Double

        public init(clickhouseDiskFreePct: Double) {
            self.clickhouseDiskFreePct = clickhouseDiskFreePct
        }
    }
}

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GenerateClusteringJobConfigResponse: Hashable, Sendable, JSON.Coded {
        public var summaryPrompt: String
        public var name: String?
        public var attributeSchemas: [String: JSON]?

        public init(summaryPrompt: String, name: String? = nil, attributeSchemas: [String: JSON]? = nil) {
            self.summaryPrompt = summaryPrompt
            self.name = name
            self.attributeSchemas = attributeSchemas
        }
    }
}
