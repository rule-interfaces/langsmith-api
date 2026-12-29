public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretsSecretItem: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var set: Bool?

        public init(name: String? = nil, set: Bool? = nil) {
            self.name = name
            self.set = set
        }
    }
}
