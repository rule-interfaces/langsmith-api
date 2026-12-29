public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkExports: BulkExports.Interface, Sendable {
        public protocol Interface {
            var destinations: LangSmithContracts3.V1.BulkExports.Destinations { get }
            var runs: LangSmithContracts3.V1.BulkExports.Runs { get }
            func list(_ query: LangSmithContracts3.V1.BulkExports.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.BulkExport]
            func create(_ request: LangSmithContracts3.V1.BulkExports.Request.Create) async throws(LangSmith.Failure) -> LangSmith.BulkExport
            func get(bulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.BulkExport
            func update(bulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts3.V1.BulkExports.Request.Update) async throws(LangSmith.Failure) -> LangSmith.BulkExport
        }
    }
}

extension LangSmithContracts3.V1.BulkExports: HTTP.Interface {}

extension LangSmithContracts3.V1.BulkExports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/bulk-exports"
        HTTP.Query.form(LangSmithContracts3.V1.BulkExports.Request.ListQuery.self)
    }
}

extension LangSmithContracts3.V1.BulkExports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/bulk-exports"
        HTTP.Body.json(LangSmithContracts3.V1.BulkExports.Request.Create.self)
    }
}

extension LangSmithContracts3.V1.BulkExports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/bulk-exports/destinations", "api/v1/bulk-exports/runs")
        "api/v1/bulk-exports"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts3.V1.BulkExports.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/bulk-exports"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts3.V1.BulkExports.Request.Update.self)
    }
}

extension LangSmithContracts3.V1.BulkExports {
    public enum Request {}
}

extension LangSmithContracts3.V1.BulkExports.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension LangSmithContracts3.V1.BulkExports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var bulkExportDestinationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Absent(LangSmithContracts3.V1.BulkExports.Request.Create.Format.parquet)
        public let format: LangSmithContracts3.V1.BulkExports.Request.Create.Format
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var allExperiments: Bool?
        public var endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filter: String?
        public var formatVersion: LangSmithContracts3.V1.BulkExports.Request.Create.FormatVersion?
        public var compression: LangSmithContracts3.V1.BulkExports.Request.Create.Compression?
        public var isRollupDisabled: Bool?
        public var intervalHours: Int64?
        public var exportFields: [String]?

        public init(
            bulkExportDestinationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            allExperiments: Bool? = nil,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filter: String? = nil,
            formatVersion: LangSmithContracts3.V1.BulkExports.Request.Create.FormatVersion? = nil,
            compression: LangSmithContracts3.V1.BulkExports.Request.Create.Compression? = nil,
            isRollupDisabled: Bool? = nil,
            intervalHours: Int64? = nil,
            exportFields: [String]? = nil
        ) {
            self.bulkExportDestinationId = bulkExportDestinationId
            self.startTime = startTime
            self.sessionId = sessionId
            self.allExperiments = allExperiments
            self.endTime = endTime
            self.filter = filter
            self.formatVersion = formatVersion
            self.compression = compression
            self.isRollupDisabled = isRollupDisabled
            self.intervalHours = intervalHours
            self.exportFields = exportFields
            self.format = .parquet
        }

        private init(
            bulkExportDestinationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            format: LangSmithContracts3.V1.BulkExports.Request.Create.Format,
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            allExperiments: Bool?,
            endTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            filter: String?,
            formatVersion: LangSmithContracts3.V1.BulkExports.Request.Create.FormatVersion?,
            compression: LangSmithContracts3.V1.BulkExports.Request.Create.Compression?,
            isRollupDisabled: Bool?,
            intervalHours: Int64?,
            exportFields: [String]?
        ) {
            self.bulkExportDestinationId = bulkExportDestinationId
            self.startTime = startTime
            self.format = format
            self.sessionId = sessionId
            self.allExperiments = allExperiments
            self.endTime = endTime
            self.filter = filter
            self.formatVersion = formatVersion
            self.compression = compression
            self.isRollupDisabled = isRollupDisabled
            self.intervalHours = intervalHours
            self.exportFields = exportFields
        }
    }
}

extension LangSmithContracts3.V1.BulkExports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Absent(LangSmithContracts3.V1.BulkExports.Request.Update.Status.cancelled)
        public let status: LangSmithContracts3.V1.BulkExports.Request.Update.Status

        public init() {
            self.status = .cancelled
        }

        private init(status: LangSmithContracts3.V1.BulkExports.Request.Update.Status) {
            self.status = status
        }
    }
}

extension LangSmithContracts3.V1.BulkExports.Request.Create.Format {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.BulkExports.Request.Create.FormatVersion {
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

extension LangSmithContracts3.V1.BulkExports.Request.Create.Compression {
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

extension LangSmithContracts3.V1.BulkExports.Request.Create {
    public enum Format: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case parquet = "Parquet"
    }
}

extension LangSmithContracts3.V1.BulkExports.Request.Create {
    public enum FormatVersion: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v1
        case v2Beta
        case other(String)
    }
}

extension LangSmithContracts3.V1.BulkExports.Request.Create {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case gzip
        case snappy
        case zstandard
        case other(String)
    }
}

extension LangSmithContracts3.V1.BulkExports.Request.Update.Status {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.BulkExports.Request.Update {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cancelled = "Cancelled"
    }
}
