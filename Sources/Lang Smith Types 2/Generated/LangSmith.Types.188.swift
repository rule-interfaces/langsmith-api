public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSandboxVolumeResponse: Hashable, Sendable, JSON.Coded {
        public var mountPath: String?
        public var readOnly: Bool?
        public var volumeId: String?
        public var volumeName: String?

        public init(mountPath: String? = nil, readOnly: Bool? = nil, volumeId: String? = nil, volumeName: String? = nil) {
            self.mountPath = mountPath
            self.readOnly = readOnly
            self.volumeId = volumeId
            self.volumeName = volumeName
        }
    }
}
