public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthzInternalAccessPolicyCreateResponse: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProductfeedbackClientContext: Hashable, Sendable, JSON.Coded {
        public var architecture: String?
        public var os: String?
        public var version: String?

        public init(architecture: String? = nil, os: String? = nil, version: String? = nil) {
            self.architecture = architecture
            self.os = os
            self.version = version
        }
    }
}
