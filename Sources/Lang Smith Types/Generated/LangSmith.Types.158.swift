public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake)
    public struct ListingBulkExportRun: Hashable, Sendable, JSON.Coded {
        public var bulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var metadata: LangSmith.ListingRunMetadata
        public var retryNumber: Int64
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: LangSmith.ListingBulkExportRun.Status
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var errors: JSON?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            bulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            metadata: LangSmith.ListingRunMetadata,
            retryNumber: Int64,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: LangSmith.ListingBulkExportRun.Status,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            errors: JSON? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.bulkExportId = bulkExportId
            self.createdAt = createdAt
            self.id = id
            self.metadata = metadata
            self.retryNumber = retryNumber
            self.startTime = startTime
            self.status = status
            self.updatedAt = updatedAt
            self.endTime = endTime
            self.errors = errors
            self.finishedAt = finishedAt
            self.sessionId = sessionId
        }
    }
}

extension LangSmith.ListingBulkExportRun.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Cancelled": .cancelled
            case "Completed": .completed
            case "Created": .created
            case "Failed": .failed
            case "TimedOut": .timedOut
            case "Running": .running
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cancelled: "Cancelled"
        case .completed: "Completed"
        case .created: "Created"
        case .failed: "Failed"
        case .timedOut: "TimedOut"
        case .running: "Running"
        case .other(let value): value
        }
    }
}

extension LangSmith.ListingBulkExportRun {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelled
        case completed
        case created
        case failed
        case timedOut
        case running
        case other(String)
    }
}
