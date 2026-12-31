public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxesSnapshotListResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.SandboxesSnapshotResponse]?
        public var nextCursor: String?
        public var offset: Int64?
        public var snapshots: [LangSmith.SandboxesSnapshotResponse]?

        public init(items: [LangSmith.SandboxesSnapshotResponse]? = nil, nextCursor: String? = nil, offset: Int64? = nil, snapshots: [LangSmith.SandboxesSnapshotResponse]? = nil) {
            self.items = items
            self.nextCursor = nextCursor
            self.offset = offset
            self.snapshots = snapshots
        }
    }
}
