public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake)
    public struct UserGroupsListUserGroupWorkspaceGrantsResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.UserGroupsUserGroupWorkspaceGrant]
        public var nextCursor: String?

        public init(items: [LangSmith.UserGroupsUserGroupWorkspaceGrant], nextCursor: String? = nil) {
            self.items = items
            self.nextCursor = nextCursor
        }
    }
}
