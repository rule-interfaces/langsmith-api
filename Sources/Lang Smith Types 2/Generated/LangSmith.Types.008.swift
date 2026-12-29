public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake)
    public struct SecretUpsert: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String?

        public init(key: String, value: String? = nil) {
            self.key = key
            self.value = value
        }
    }
}

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretConfigInput: Hashable, Sendable, JSON.Coded {
        public var hostPattern: String
        public var headerName: String?
        public var headerValueTemplate: String?

        public init(hostPattern: String, headerName: String? = nil, headerValueTemplate: String? = nil) {
            self.hostPattern = hostPattern
            self.headerName = headerName
            self.headerValueTemplate = headerValueTemplate
        }
    }
}
