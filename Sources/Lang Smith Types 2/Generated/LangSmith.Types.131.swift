public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesUploadResponse: Hashable, Sendable, JSON.Coded {
        public var path: String?
        public var written: Int64?

        public init(path: String? = nil, written: Int64? = nil) {
            self.path = path
            self.written = written
        }
    }
}
