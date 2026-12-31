public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SandboxapiCommandHistoryOutputChunk: Hashable, Sendable, JSON.Coded {
        public var data: IETF.RFC.`4648`.Base64.Bytes?
        public var dataOffsetBytes: Int64?
        public var events: [LangSmith.SandboxapiCommandHistoryOutputEvent]?
        public var isEof: Bool?
        public var isTruncated: Bool?
        public var nextOffsetBytes: Int64?
        public var requestedOffsetBytes: Int64?
        public var totalSizeBytes: Int64?

        public init(
            data: IETF.RFC.`4648`.Base64.Bytes? = nil,
            dataOffsetBytes: Int64? = nil,
            events: [LangSmith.SandboxapiCommandHistoryOutputEvent]? = nil,
            isEof: Bool? = nil,
            isTruncated: Bool? = nil,
            nextOffsetBytes: Int64? = nil,
            requestedOffsetBytes: Int64? = nil,
            totalSizeBytes: Int64? = nil
        ) {
            self.data = data
            self.dataOffsetBytes = dataOffsetBytes
            self.events = events
            self.isEof = isEof
            self.isTruncated = isTruncated
            self.nextOffsetBytes = nextOffsetBytes
            self.requestedOffsetBytes = requestedOffsetBytes
            self.totalSizeBytes = totalSizeBytes
        }
    }
}
