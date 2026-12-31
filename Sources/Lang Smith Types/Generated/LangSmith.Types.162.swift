public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSandboxMountAuthConfig: Hashable, Sendable, JSON.Coded {
        public var aws: LangSmith.SandboxesSandboxAWSMountAuthConfig?
        public var azure: LangSmith.SandboxesSandboxAzureMountAuthConfig?
        public var gcp: LangSmith.SandboxesSandboxGCPMountAuthConfig?

        public init(aws: LangSmith.SandboxesSandboxAWSMountAuthConfig? = nil, azure: LangSmith.SandboxesSandboxAzureMountAuthConfig? = nil, gcp: LangSmith.SandboxesSandboxGCPMountAuthConfig? = nil) {
            self.aws = aws
            self.azure = azure
            self.gcp = gcp
        }
    }
}
