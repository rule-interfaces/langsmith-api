public import JSON
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InfoBatchIngestConfig: Hashable, Sendable, JSON.Coded {
        public var scaleDownNemptyTrigger: Int64?
        public var scaleUpNthreadsLimit: Int64?
        public var scaleUpQsizeTrigger: Int64?
        public var sizeLimit: Int64?
        public var sizeLimitBytes: Int64?
        public var useMultipartEndpoint: Bool?

        public init(
            scaleDownNemptyTrigger: Int64? = nil,
            scaleUpNthreadsLimit: Int64? = nil,
            scaleUpQsizeTrigger: Int64? = nil,
            sizeLimit: Int64? = nil,
            sizeLimitBytes: Int64? = nil,
            useMultipartEndpoint: Bool? = nil
        ) {
            self.scaleDownNemptyTrigger = scaleDownNemptyTrigger
            self.scaleUpNthreadsLimit = scaleUpNthreadsLimit
            self.scaleUpQsizeTrigger = scaleUpQsizeTrigger
            self.sizeLimit = sizeLimit
            self.sizeLimitBytes = sizeLimitBytes
            self.useMultipartEndpoint = useMultipartEndpoint
        }
    }
}
