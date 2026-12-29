public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSandboxGCPMountWorkloadIdentityAuthConfig: Hashable, Sendable, JSON.Coded {
        public var workloadIdentityProvider: String
        public var serviceAccountEmail: String?
        public var subjectScope: String?

        public init(workloadIdentityProvider: String, serviceAccountEmail: String? = nil, subjectScope: String? = nil) {
            self.workloadIdentityProvider = workloadIdentityProvider
            self.serviceAccountEmail = serviceAccountEmail
            self.subjectScope = subjectScope
        }
    }
}
