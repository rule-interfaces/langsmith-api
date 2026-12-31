public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSnapshotNameTag: Hashable, Sendable, JSON.Coded {
        public var snapshotId: String?
        public var tag: String?

        public init(snapshotId: String? = nil, tag: String? = nil) {
            self.snapshotId = snapshotId
            self.tag = tag
        }
    }
}
