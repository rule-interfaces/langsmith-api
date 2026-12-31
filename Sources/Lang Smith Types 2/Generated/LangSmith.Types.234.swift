public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake)
    public struct ListingRunProgress: Hashable, Sendable, JSON.Coded {
        public var exportPath: String
        public var exportedFiles: [String]
        public var rowsWritten: Int64
        public var latestCursor: String?
        public var pendingUpload: LangSmith.ListingPendingUpload?

        public init(exportPath: String, exportedFiles: [String], rowsWritten: Int64, latestCursor: String? = nil, pendingUpload: LangSmith.ListingPendingUpload? = nil) {
            self.exportPath = exportPath
            self.exportedFiles = exportedFiles
            self.rowsWritten = rowsWritten
            self.latestCursor = latestCursor
            self.pendingUpload = pendingUpload
        }
    }
}
