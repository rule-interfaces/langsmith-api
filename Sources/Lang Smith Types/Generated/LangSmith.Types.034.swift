public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkExportRun: Hashable, Sendable, JSON.Coded {
        public var bulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var metadata: LangSmith.BulkExportRunMetadata
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: LangSmith.BulkExportRun.Status
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var retryNumber: Int64?
        public var errors: JSON?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            bulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            metadata: LangSmith.BulkExportRunMetadata,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: LangSmith.BulkExportRun.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            retryNumber: Int64? = nil,
            errors: JSON? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.bulkExportId = bulkExportId
            self.metadata = metadata
            self.id = id
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.sessionId = sessionId
            self.retryNumber = retryNumber
            self.errors = errors
            self.finishedAt = finishedAt
            self.startTime = startTime
            self.endTime = endTime
        }
    }
}

extension LangSmith.BulkExportRun.Status {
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

extension LangSmith.BulkExportRun {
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
