public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake)
    public struct ListingPendingUpload: Hashable, Sendable, JSON.Coded {
        public var filePath: String
        public var rowsCount: Int64
        public var targetCursor: String?

        public init(filePath: String, rowsCount: Int64, targetCursor: String? = nil) {
            self.filePath = filePath
            self.rowsCount = rowsCount
            self.targetCursor = targetCursor
        }
    }
}
