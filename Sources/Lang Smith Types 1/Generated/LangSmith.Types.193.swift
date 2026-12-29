public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake)
    public struct OCSFHttpResponse: Hashable, Sendable, JSON.Coded {
        public var code: Int64?

        public init(code: Int64? = nil) {
            self.code = code
        }
    }
}
