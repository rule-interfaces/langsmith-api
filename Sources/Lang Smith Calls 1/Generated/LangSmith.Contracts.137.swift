import Lang_Smith_Contracts_1
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmith.Path.V1.AuditLogs {
    public struct Operations: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1.AuditLogs {
    public var operations: LangSmith.Path.V1.AuditLogs.Operations { .init(contract: contract) }
}

extension LangSmith.Path.V1.AuditLogs.Operations {
    public func get() async throws(LangSmith.Failure) -> LangSmith.ListAuditLogOperationsResponse { try await self.contract.v1.auditLogs.operations.get() }
}
