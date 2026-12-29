public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts1.V1.AuditLogs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func get() async throws(LangSmith.Failure) -> LangSmith.ListAuditLogOperationsResponse
        }
    }
}

extension LangSmithContracts1.V1.AuditLogs.Operations: HTTP.Interface {}

extension LangSmithContracts1.V1.AuditLogs.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/audit-logs/operations"
    }
}
