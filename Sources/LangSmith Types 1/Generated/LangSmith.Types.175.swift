public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgsOrg: Hashable, Sendable, JSON.Coded {
        public var displayName: String?
        public var id: String?
        public var isPersonal: Bool?

        public init(displayName: String? = nil, id: String? = nil, isPersonal: Bool? = nil) {
            self.displayName = displayName
            self.id = id
            self.isPersonal = isPersonal
        }
    }
}
