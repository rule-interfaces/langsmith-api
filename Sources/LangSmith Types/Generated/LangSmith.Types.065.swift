public import JSON
public import JSON_Macros
public import LangSmith_Types_1
public import LangSmith_Types_2

extension LangSmith {
    @Coded(keys: .snake)
    public struct UserGroupsListUserGroupAccessPoliciesResponse: Hashable, Sendable, JSON.Coded {
        public var items: [LangSmith.UserGroupsUserGroupAccessPolicy]
        public var nextCursor: String?

        public init(items: [LangSmith.UserGroupsUserGroupAccessPolicy], nextCursor: String? = nil) {
            self.items = items
            self.nextCursor = nextCursor
        }
    }
}
