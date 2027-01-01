public import Async_Sequence
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resume: Resume.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                sandboxId: String,
                _ request: LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Resume.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> Async.Sequence.Witness<LangSmith.StreamEvent, LangSmith.Failure>
        }
    }
}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Resume: HTTP.Interface {}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Resume.Run: HTTP.Streaming {
    public typealias Part = LangSmith.StreamEvent

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v2/sandboxes"
        \.sandboxId
        "execute/stream/resume"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "text/event-stream"))
        HTTP.Body.json(LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Resume.RequestValues.CallAsFunction.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.text, end: .part("event", ["exit", "ack_required"])) }
}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Resume {
    public enum RequestValues {}
}

extension LangSmithContracts.API.V2.Sandboxes.Execute.Stream.Resume.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var commandId: String?
        public var stderrOffset: Int64?
        public var stdoutOffset: Int64?

        public init(commandId: String? = nil, stderrOffset: Int64? = nil, stdoutOffset: Int64? = nil) {
            self.commandId = commandId
            self.stderrOffset = stderrOffset
            self.stdoutOffset = stdoutOffset
        }
    }
}
