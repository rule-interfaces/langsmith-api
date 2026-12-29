public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesDownloadURLResponse: Hashable, Sendable, JSON.Coded {
        public var downloadUrl: String
        public var token: String
        public var expiresAt: String?

        public init(downloadUrl: String, token: String, expiresAt: String? = nil) {
            self.downloadUrl = downloadUrl
            self.token = token
            self.expiresAt = expiresAt
        }
    }
}
