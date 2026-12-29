public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Lang_Smith_Contracts_1
public import Lang_Smith_Types

extension LangSmith.Path.V1 {
    public struct AuditLogs: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var auditLogs: LangSmith.Path.V1.AuditLogs { .init(contract: contract) }
}

extension LangSmith.Path.V1.AuditLogs {
    public func list(
        startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        pageSize: Int64? = nil,
        limit: Int64? = nil,
        cursor: String? = nil,
        workspaceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        operations: [LangSmithContracts1.V1.AuditLogs.Request.ListQuery.Operations]? = nil,
        actorLsUserIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        actorApiKeyIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        resourceIds: [String]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.ListAuditLogsOCSFResponse {
        try await self.contract.v1.auditLogs.list(
            LangSmithContracts1.V1.AuditLogs.Request.ListQuery(
                startTime: startTime,
                endTime: endTime,
                pageSize: pageSize,
                limit: limit,
                cursor: cursor,
                workspaceId: workspaceId,
                operations: operations,
                actorLsUserIds: actorLsUserIds,
                actorApiKeyIds: actorApiKeyIds,
                resourceIds: resourceIds
            )
        )
    }
}
