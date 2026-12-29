public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesBrowserTab: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var title: String?
        public var url: String?

        public init(id: String? = nil, title: String? = nil, url: String? = nil) {
            self.id = id
            self.title = title
            self.url = url
        }
    }
}
