public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BulkExport: Hashable, Sendable, JSON.Coded {
        public var bulkExportDestinationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Absent(LangSmith.BulkExport.Format.parquet)
        public let format: LangSmith.BulkExport.Format
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var status: LangSmith.BulkExport.Status
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var allExperiments: Bool?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filter: String?
        public var formatVersion: LangSmith.BulkExport.FormatVersion?
        public var compression: LangSmith.BulkExport.Compression?
        public var isRollupDisabled: Bool?
        public var intervalHours: Int64?
        public var exportFields: [String]?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sourceBulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            bulkExportDestinationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: LangSmith.BulkExport.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            allExperiments: Bool? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filter: String? = nil,
            formatVersion: LangSmith.BulkExport.FormatVersion? = nil,
            compression: LangSmith.BulkExport.Compression? = nil,
            isRollupDisabled: Bool? = nil,
            intervalHours: Int64? = nil,
            exportFields: [String]? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sourceBulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.bulkExportDestinationId = bulkExportDestinationId
            self.startTime = startTime
            self.id = id
            self.tenantId = tenantId
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.sessionId = sessionId
            self.allExperiments = allExperiments
            self.endTime = endTime
            self.filter = filter
            self.formatVersion = formatVersion
            self.compression = compression
            self.isRollupDisabled = isRollupDisabled
            self.intervalHours = intervalHours
            self.exportFields = exportFields
            self.finishedAt = finishedAt
            self.sourceBulkExportId = sourceBulkExportId
            self.format = .parquet
        }

        private init(
            bulkExportDestinationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            format: LangSmith.BulkExport.Format,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            status: LangSmith.BulkExport.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            allExperiments: Bool?,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            filter: String?,
            formatVersion: LangSmith.BulkExport.FormatVersion?,
            compression: LangSmith.BulkExport.Compression?,
            isRollupDisabled: Bool?,
            intervalHours: Int64?,
            exportFields: [String]?,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            sourceBulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        ) {
            self.bulkExportDestinationId = bulkExportDestinationId
            self.startTime = startTime
            self.format = format
            self.id = id
            self.tenantId = tenantId
            self.status = status
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.sessionId = sessionId
            self.allExperiments = allExperiments
            self.endTime = endTime
            self.filter = filter
            self.formatVersion = formatVersion
            self.compression = compression
            self.isRollupDisabled = isRollupDisabled
            self.intervalHours = intervalHours
            self.exportFields = exportFields
            self.finishedAt = finishedAt
            self.sourceBulkExportId = sourceBulkExportId
        }
    }
}

extension LangSmith.BulkExport.Format {
    public var description: String { rawValue }
}

extension LangSmith.BulkExport.FormatVersion {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "v1": .v1
            case "v2_beta": .v2Beta
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .v1: "v1"
        case .v2Beta: "v2_beta"
        case .other(let value): value
        }
    }
}

extension LangSmith.BulkExport.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "gzip": .gzip
            case "snappy": .snappy
            case "zstandard": .zstandard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .gzip: "gzip"
        case .snappy: "snappy"
        case .zstandard: "zstandard"
        case .other(let value): value
        }
    }
}

extension LangSmith.BulkExport.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Cancelled": .cancelled
            case "Completed": .completed
            case "Created": .created
            case "IntervalScheduled": .intervalScheduled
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
        case .intervalScheduled: "IntervalScheduled"
        case .failed: "Failed"
        case .timedOut: "TimedOut"
        case .running: "Running"
        case .other(let value): value
        }
    }
}

extension LangSmith.BulkExport {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case parquet = "Parquet"
    }
}

extension LangSmith.BulkExport {
    public enum FormatVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v1
        case v2Beta
        case other(String)
    }
}

extension LangSmith.BulkExport {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case gzip
        case snappy
        case zstandard
        case other(String)
    }
}

extension LangSmith.BulkExport {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cancelled
        case completed
        case created
        case intervalScheduled
        case failed
        case timedOut
        case running
        case other(String)
    }
}
