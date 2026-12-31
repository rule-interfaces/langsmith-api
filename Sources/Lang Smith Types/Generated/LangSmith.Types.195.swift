public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSandboxGCPMountServiceAccountAuthConfig: Hashable, Sendable, JSON.Coded {
        public var serviceAccountJson: LangSmith.SandboxesProxySecretValue

        public init(serviceAccountJson: LangSmith.SandboxesProxySecretValue) {
            self.serviceAccountJson = serviceAccountJson
        }
    }
}
