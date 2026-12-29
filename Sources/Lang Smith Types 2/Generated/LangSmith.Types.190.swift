public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesVolumeAttachmentResponse: Hashable, Sendable, JSON.Coded {
        public var mountPath: String?
        public var readOnly: Bool?
        public var sandboxId: String?
        public var sandboxName: String?

        public init(mountPath: String? = nil, readOnly: Bool? = nil, sandboxId: String? = nil, sandboxName: String? = nil) {
            self.mountPath = mountPath
            self.readOnly = readOnly
            self.sandboxId = sandboxId
            self.sandboxName = sandboxName
        }
    }
}
