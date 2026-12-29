public import Coder
import Form_IETF_RFC_4122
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
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Public {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Threads: Threads.Interface, Sendable {
        public protocol Interface {
            var messages: LangSmithContracts.API.V2.Public.Threads.Messages { get }
            var runs: LangSmithContracts.API.V2.Public.Threads.Runs { get }
            var stats: LangSmithContracts.API.V2.Public.Threads.Stats { get }
            var traces: LangSmithContracts.API.V2.Public.Threads.Traces { get }
            func get(shareToken: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.ThreadshareThreadManifest
        }
    }
}

extension LangSmithContracts.API.V2.Public.Threads: HTTP.Interface {}

extension LangSmithContracts.API.V2.Public.Threads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/public/threads"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}
