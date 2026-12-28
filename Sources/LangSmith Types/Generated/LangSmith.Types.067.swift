public import JSON
public import JSON_Macros
public import LangSmith_Types_1
public import LangSmith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserGroupsAddUserGroupMembersResponse: Hashable, Sendable, JSON.Coded {
        public var statuses: [LangSmith.UserGroupsUserGroupMemberStatus]

        public init(statuses: [LangSmith.UserGroupsUserGroupMemberStatus]) {
            self.statuses = statuses
        }
    }
}
