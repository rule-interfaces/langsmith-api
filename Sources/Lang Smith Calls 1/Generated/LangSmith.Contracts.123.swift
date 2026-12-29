public import Coder
public import IETF_RFC_9562
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmith.Path.V1.Workspaces.Current.Members {
    public struct Active: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.Workspaces.Current.Members {
    public var active: LangSmith.Path.V1.Workspaces.Current.Members.Active { .init(contract: contract) }
}

extension LangSmith.Path.V1.Workspaces.Current.Members.Active {
    public func list(
        limit: Int64? = nil,
        offset: Int64? = nil,
        emails: [String]? = nil,
        q: String? = nil,
        sortByDesc: Bool? = nil,
        lsUserIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        userIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        isDisabled: Bool? = nil,
        sortBy: LangSmithContracts1.V1.Workspaces.Current.Members.Active.Request.ListQuery.SortBy? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.MemberIdentity] {
        try await self.contract.v1.workspaces.current.members.active.list(
            LangSmithContracts1.V1.Workspaces.Current.Members.Active.Request.ListQuery(
                limit: limit,
                offset: offset,
                emails: emails,
                q: q,
                sortByDesc: sortByDesc,
                lsUserIds: lsUserIds,
                userIds: userIds,
                isDisabled: isDisabled,
                sortBy: sortBy
            )
        )
    }
}
