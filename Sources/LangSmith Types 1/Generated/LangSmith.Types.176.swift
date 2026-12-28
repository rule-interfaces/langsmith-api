public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake)
    public struct ListingBulkExport: Hashable, Sendable, JSON.Coded {
        public var allExperiments: Bool
        public var bulkExportDestinationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var compression: LangSmith.ListingBulkExport.Compression
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let format: LangSmith.ListingBulkExport.Format
        public var formatVersion: LangSmith.ListingBulkExport.FormatVersion
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isRollupDisabled: Bool
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: LangSmith.ListingBulkExport.Status
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var exportFields: [String]?
        public var filter: String?
        public var finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var intervalHours: Int64?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sourceBulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            allExperiments: Bool,
            bulkExportDestinationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            compression: LangSmith.ListingBulkExport.Compression,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            formatVersion: LangSmith.ListingBulkExport.FormatVersion,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isRollupDisabled: Bool,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: LangSmith.ListingBulkExport.Status,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            exportFields: [String]? = nil,
            filter: String? = nil,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            intervalHours: Int64? = nil,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceBulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.allExperiments = allExperiments
            self.bulkExportDestinationId = bulkExportDestinationId
            self.compression = compression
            self.createdAt = createdAt
            self.formatVersion = formatVersion
            self.id = id
            self.isRollupDisabled = isRollupDisabled
            self.startTime = startTime
            self.status = status
            self.tenantId = tenantId
            self.updatedAt = updatedAt
            self.endTime = endTime
            self.exportFields = exportFields
            self.filter = filter
            self.finishedAt = finishedAt
            self.intervalHours = intervalHours
            self.sessionId = sessionId
            self.sourceBulkExportId = sourceBulkExportId
            self.format = .parquet
        }

        private init(
            allExperiments: Bool,
            bulkExportDestinationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            compression: LangSmith.ListingBulkExport.Compression,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            format: LangSmith.ListingBulkExport.Format,
            formatVersion: LangSmith.ListingBulkExport.FormatVersion,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            isRollupDisabled: Bool,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: LangSmith.ListingBulkExport.Status,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            exportFields: [String]?,
            filter: String?,
            finishedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            intervalHours: Int64?,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            sourceBulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        ) {
            self.allExperiments = allExperiments
            self.bulkExportDestinationId = bulkExportDestinationId
            self.compression = compression
            self.createdAt = createdAt
            self.format = format
            self.formatVersion = formatVersion
            self.id = id
            self.isRollupDisabled = isRollupDisabled
            self.startTime = startTime
            self.status = status
            self.tenantId = tenantId
            self.updatedAt = updatedAt
            self.endTime = endTime
            self.exportFields = exportFields
            self.filter = filter
            self.finishedAt = finishedAt
            self.intervalHours = intervalHours
            self.sessionId = sessionId
            self.sourceBulkExportId = sourceBulkExportId
        }
    }
}

extension LangSmith.ListingBulkExport.Compression {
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

extension LangSmith.ListingBulkExport.Format {
    public var description: String { rawValue }
}

extension LangSmith.ListingBulkExport.FormatVersion {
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

extension LangSmith.ListingBulkExport.Status {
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

extension LangSmith.ListingBulkExport {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case gzip
        case snappy
        case zstandard
        case other(String)
    }
}

extension LangSmith.ListingBulkExport {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case parquet = "Parquet"
    }
}

extension LangSmith.ListingBulkExport {
    public enum FormatVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v1
        case v2Beta
        case other(String)
    }
}

extension LangSmith.ListingBulkExport {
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
