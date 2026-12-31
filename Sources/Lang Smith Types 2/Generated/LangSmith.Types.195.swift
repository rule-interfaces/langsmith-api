public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiFileInfo: Hashable, Sendable, JSON.Coded {
        public var isDir: Bool?
        public var modifiedAt: String?
        public var path: String?
        public var sizeBytes: Int64?

        public init(isDir: Bool? = nil, modifiedAt: String? = nil, path: String? = nil, sizeBytes: Int64? = nil) {
            self.isDir = isDir
            self.modifiedAt = modifiedAt
            self.path = path
            self.sizeBytes = sizeBytes
        }
    }
}
