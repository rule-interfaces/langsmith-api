public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkExports: BulkExports.Interface, Sendable {
        public protocol Interface {
            var destinations: LangSmithContracts.API.V2.Platform.BulkExports.Destinations { get }
            var runs: LangSmithContracts.API.V2.Platform.BulkExports.Runs { get }
            func list(_ query: LangSmithContracts.API.V2.Platform.BulkExports.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.ListingListBulkExportsResponse
        }
    }
}

extension LangSmithContracts.API.V2.Platform.BulkExports: HTTP.Interface {}

extension LangSmithContracts.API.V2.Platform.BulkExports.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/platform/bulk-exports"
        HTTP.Query.form(LangSmithContracts.API.V2.Platform.BulkExports.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Platform.BulkExports {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Platform.BulkExports.Request {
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
