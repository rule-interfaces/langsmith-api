public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSnapshotImageConfig: Hashable, Sendable, JSON.Coded {
        public var cmd: [String]?
        public var entrypoint: [String]?
        public var exposedPorts: [Int64]?

        public init(cmd: [String]? = nil, entrypoint: [String]? = nil, exposedPorts: [Int64]? = nil) {
            self.cmd = cmd
            self.entrypoint = entrypoint
            self.exposedPorts = exposedPorts
        }
    }
}
