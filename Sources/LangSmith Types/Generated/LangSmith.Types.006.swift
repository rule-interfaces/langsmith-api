public import JSON
public import JSON_Macros
public import LangSmith_Types_1
public import LangSmith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkspaceSecret: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var configs: [LangSmith.SecretConfig]?

        public init(key: String, configs: [LangSmith.SecretConfig]? = nil) {
            self.key = key
            self.configs = configs
        }
    }
}
