public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiGrepMatch: Hashable, Sendable, JSON.Coded {
        public var line: Int64?
        public var path: String?
        public var text: String?

        public init(line: Int64? = nil, path: String? = nil, text: String? = nil) {
            self.line = line
            self.path = path
            self.text = text
        }
    }
}
