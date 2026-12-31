public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSandboxAWSMountRoleAuthConfig: Hashable, Sendable, JSON.Coded {
        public var roleArn: String
        public var subjectScope: String?

        public init(roleArn: String, subjectScope: String? = nil) {
            self.roleArn = roleArn
            self.subjectScope = subjectScope
        }
    }
}
