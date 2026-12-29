public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesLoadBrowserExtensionsResponse: Hashable, Sendable, JSON.Coded {
        public var loaded: [String]?

        public init(loaded: [String]? = nil) {
            self.loaded = loaded
        }
    }
}
