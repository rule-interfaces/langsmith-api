public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSandboxAzureMountWorkloadIdentityAuthConfig: Hashable, Sendable, JSON.Coded {
        public var tenantId: String
        public var clientId: String
        public var subjectScope: String?

        public init(tenantId: String, clientId: String, subjectScope: String? = nil) {
            self.tenantId = tenantId
            self.clientId = clientId
            self.subjectScope = subjectScope
        }
    }
}
