public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeaturesFeatureConfig: Hashable, Sendable, JSON.Coded {
        public var defaultModel: String?
        public var disabledModels: [String]?
        public var feature: String?
        public var orgDisabledProviders: [String]?

        public init(defaultModel: String? = nil, disabledModels: [String]? = nil, feature: String? = nil, orgDisabledProviders: [String]? = nil) {
            self.defaultModel = defaultModel
            self.disabledModels = disabledModels
            self.feature = feature
            self.orgDisabledProviders = orgDisabledProviders
        }
    }
}
