public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListAuditLogOperationsResponse: Hashable, Sendable, JSON.Coded {
        public var operations: [String]

        public init(operations: [String]) {
            self.operations = operations
        }
    }
}
