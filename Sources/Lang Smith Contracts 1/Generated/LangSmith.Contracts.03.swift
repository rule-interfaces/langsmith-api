public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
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
public import Lang_Smith_Types

extension LangSmithContracts1.V1.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func get(sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts1.V1.Sessions.Metadata.Request.GetQuery) async throws(LangSmith.Failure) -> [String: [String]]
        }
    }
}

extension LangSmithContracts1.V1.Sessions.Metadata: HTTP.Interface {}

extension LangSmithContracts1.V1.Sessions.Metadata.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/sessions"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "metadata"
        HTTP.Query.form(LangSmithContracts1.V1.Sessions.Metadata.Request.GetQuery.self)
    }
}

extension LangSmithContracts1.V1.Sessions.Metadata {
    public enum Request {}
}

extension LangSmithContracts1.V1.Sessions.Metadata.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var metadataKeys: [String]?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var k: Int64?
        public var rootRunsOnly: Bool?

        public init(metadataKeys: [String]? = nil, startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, k: Int64? = nil, rootRunsOnly: Bool? = nil) {
            self.metadataKeys = metadataKeys
            self.startTime = startTime
            self.k = k
            self.rootRunsOnly = rootRunsOnly
        }
    }
}
