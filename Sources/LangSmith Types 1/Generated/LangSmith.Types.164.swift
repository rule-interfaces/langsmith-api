public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgsLinkedLoginMethod: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var provider: String?
        public var provisioning: String?

        public init(id: String? = nil, provider: String? = nil, provisioning: String? = nil) {
            self.id = id
            self.provider = provider
            self.provisioning = provisioning
        }
    }
}
