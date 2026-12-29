public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Platform.BulkExports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            func list(
                bulkExportId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts.API.V2.Platform.BulkExports.Runs.Request.ListQuery
            ) async throws(LangSmith.Failure) -> LangSmith.ListingListBulkExportRunsResponse
        }
    }
}

extension LangSmithContracts.API.V2.Platform.BulkExports.Runs: HTTP.Interface {}

extension LangSmithContracts.API.V2.Platform.BulkExports.Runs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/platform/bulk-exports"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "runs"
        HTTP.Query.form(LangSmithContracts.API.V2.Platform.BulkExports.Runs.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Platform.BulkExports.Runs {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Platform.BulkExports.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?

        public init(pageSize: Int64? = nil, cursor: String? = nil) {
            self.pageSize = pageSize
            self.cursor = cursor
        }
    }
}
