public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OCSFHttpRequest: Hashable, Sendable, JSON.Coded {
        public var httpMethod: String
        public var url: LangSmith.OCSFUrl

        public init(httpMethod: String, url: LangSmith.OCSFUrl) {
            self.httpMethod = httpMethod
            self.url = url
        }
    }
}
