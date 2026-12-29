public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesVolumeMountRequest: Hashable, Sendable, JSON.Coded {
        public var mountPath: String
        public var volume: String
        public var readOnly: Bool?

        public init(mountPath: String, volume: String, readOnly: Bool? = nil) {
            self.mountPath = mountPath
            self.volume = volume
            self.readOnly = readOnly
        }
    }
}
