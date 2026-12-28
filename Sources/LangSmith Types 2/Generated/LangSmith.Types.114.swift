public import JSON
public import JSON_Macros
public import LangSmith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSandboxStatusResponse: Hashable, Sendable, JSON.Coded {
        public var status: String?
        public var statusMessage: String?

        public init(status: String? = nil, statusMessage: String? = nil) {
            self.status = status
            self.statusMessage = statusMessage
        }
    }
}
