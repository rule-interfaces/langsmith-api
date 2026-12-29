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

extension LangSmithContracts.API.V2.Platform.BulkExports {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Destinations: Destinations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts.API.V2.Platform.BulkExports.Destinations.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.ListingListBulkExportDestinationsResponse
        }
    }
}

extension LangSmithContracts.API.V2.Platform.BulkExports.Destinations: HTTP.Interface {}

extension LangSmithContracts.API.V2.Platform.BulkExports.Destinations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/platform/bulk-exports/destinations"
        HTTP.Query.form(LangSmithContracts.API.V2.Platform.BulkExports.Destinations.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Platform.BulkExports.Destinations {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Platform.BulkExports.Destinations.Request {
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
