public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OCSFUnmapped: Hashable, Sendable, JSON.Coded {
        public var originalAuditLog: LangSmith.AuditLogMessage

        @inline(never)
        public init(originalAuditLog: LangSmith.AuditLogMessage) {
            self.originalAuditLog = originalAuditLog
        }
    }
}
