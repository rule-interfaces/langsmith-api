public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkExportRunProgress: Hashable, Sendable, JSON.Coded {
        public var rowsWritten: Int64
        public var exportedFiles: [String]
        public var exportPath: String
        public var latestCursor: String?
        public var pendingUpload: LangSmith.PendingUpload?

        public init(rowsWritten: Int64, exportedFiles: [String], exportPath: String, latestCursor: String? = nil, pendingUpload: LangSmith.PendingUpload? = nil) {
            self.rowsWritten = rowsWritten
            self.exportedFiles = exportedFiles
            self.exportPath = exportPath
            self.latestCursor = latestCursor
            self.pendingUpload = pendingUpload
        }
    }
}
