public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types

extension LangSmithContracts3.V1.BulkExports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts3.V1.BulkExports.Runs.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.BulkExportRun]
            func list(
                bulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts3.V1.BulkExports.Runs.Request.ListBulkExportIdQuery
            ) async throws(LangSmith.Failure) -> [LangSmith.BulkExportRun]
            func get(bulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.BulkExportRun
        }
    }
}

extension LangSmithContracts3.V1.BulkExports.Runs: HTTP.Interface {}

extension LangSmithContracts3.V1.BulkExports.Runs.ListQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/bulk-exports/runs"
        HTTP.Query.form(LangSmithContracts3.V1.BulkExports.Runs.Request.ListQuery.self)
    }
}

extension LangSmithContracts3.V1.BulkExports.Runs.ListBulkExportId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/bulk-exports/destinations/{}")
        "api/v1/bulk-exports"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Query.form(LangSmithContracts3.V1.BulkExports.Runs.Request.ListBulkExportIdQuery.self)
    }
}

extension LangSmithContracts3.V1.BulkExports.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/bulk-exports"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts3.V1.BulkExports.Runs {
    public enum Request {}
}

extension LangSmithContracts3.V1.BulkExports.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var sourceBulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var limit: Int64?
        public var offset: Int64?

        public init(sourceBulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, limit: Int64? = nil, offset: Int64? = nil) {
            self.sourceBulkExportId = sourceBulkExportId
            self.limit = limit
            self.offset = offset
        }
    }
}

extension LangSmithContracts3.V1.BulkExports.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListBulkExportIdQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}
