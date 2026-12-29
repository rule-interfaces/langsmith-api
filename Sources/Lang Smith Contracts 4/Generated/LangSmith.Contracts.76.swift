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
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Fleet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Threads: Threads.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts4.V1.Fleet.Threads.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.ThreadsListThreadsResponse
            func create(_ request: LangSmithContracts4.V1.Fleet.Threads.Request.Create) async throws(LangSmith.Failure) -> LangSmith.ThreadsThread
            func get(threadId: String, _ query: LangSmithContracts4.V1.Fleet.Threads.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.ThreadsThreadDetail
            func update(threadId: String, _ request: LangSmithContracts4.V1.Fleet.Threads.Request.Update) async throws(LangSmith.Failure) -> LangSmith.ThreadsUpdateThreadResponse
            func sandboxActivation(threadId: String) async throws(LangSmith.Failure) -> LangSmith.ThreadsSandboxRef
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Threads: HTTP.Interface {}

extension LangSmithContracts4.V1.Fleet.Threads.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/fleet/threads"
        HTTP.Query.form(LangSmithContracts4.V1.Fleet.Threads.Request.ListQuery.self)
    }
}

extension LangSmithContracts4.V1.Fleet.Threads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/fleet/threads"
        HTTP.Body.json(LangSmithContracts4.V1.Fleet.Threads.Request.Create.self)
    }
}

extension LangSmithContracts4.V1.Fleet.Threads.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/fleet/threads"
        \.threadId
        HTTP.Query.form(LangSmithContracts4.V1.Fleet.Threads.Request.GetQuery.self)
    }
}

extension LangSmithContracts4.V1.Fleet.Threads.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/fleet/threads"
        \.threadId
        HTTP.Body.json(LangSmithContracts4.V1.Fleet.Threads.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Fleet.Threads.SandboxActivation: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/fleet/threads"
        \.threadId
        "sandbox-activation"
    }
}

extension LangSmithContracts4.V1.Fleet.Threads {
    public enum Request {}
}

extension LangSmithContracts4.V1.Fleet.Threads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var agentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var pageSize: Int64?
        public var cursor: String?
        public var status: LangSmithContracts4.V1.Fleet.Threads.Request.ListQuery.Status?
        public var isPinned: Bool?
        public var testRun: Bool?
        public var include: LangSmith.Joined<LangSmithContracts4.V1.Fleet.Threads.Request.ListQuery.Include>?

        public init(
            agentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            pageSize: Int64? = nil,
            cursor: String? = nil,
            status: LangSmithContracts4.V1.Fleet.Threads.Request.ListQuery.Status? = nil,
            isPinned: Bool? = nil,
            testRun: Bool? = nil,
            include: LangSmith.Joined<LangSmithContracts4.V1.Fleet.Threads.Request.ListQuery.Include>? = nil
        ) {
            self.agentId = agentId
            self.pageSize = pageSize
            self.cursor = cursor
            self.status = status
            self.isPinned = isPinned
            self.testRun = testRun
            self.include = include
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Threads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var agentId: String?
        public var ifExists: LangSmithContracts4.V1.Fleet.Threads.Request.Create.IfExists?
        public var metadata: JSON?
        public var options: LangSmith.ThreadsCreateThreadOptions?
        public var threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            agentId: String? = nil,
            ifExists: LangSmithContracts4.V1.Fleet.Threads.Request.Create.IfExists? = nil,
            metadata: JSON? = nil,
            options: LangSmith.ThreadsCreateThreadOptions? = nil,
            threadId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.agentId = agentId
            self.ifExists = ifExists
            self.metadata = metadata
            self.options = options
            self.threadId = threadId
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Threads.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var include: LangSmith.Joined<String>?
        public var select: LangSmith.Joined<String>?

        public init(include: LangSmith.Joined<String>? = nil, select: LangSmith.Joined<String>? = nil) {
            self.include = include
            self.select = select
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Threads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var metadata: LangSmith.ThreadsUpdateThreadMetadata?
        public var title: String?

        public init(metadata: LangSmith.ThreadsUpdateThreadMetadata? = nil, title: String? = nil) {
            self.metadata = metadata
            self.title = title
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Threads.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension LangSmithContracts4.V1.Fleet.Threads.Request.ListQuery.Include {
    public var description: String { rawValue }
}

extension LangSmithContracts4.V1.Fleet.Threads.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case idle
        case busy
        case interrupted
        case error
    }
}

extension LangSmithContracts4.V1.Fleet.Threads.Request.ListQuery {
    public enum Include: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case agent
        case lastMessage = "last_message"
    }
}

extension LangSmithContracts4.V1.Fleet.Threads.Request.Create.IfExists {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "do_nothing": .doNothing
            case "raise": .raise
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .doNothing: "do_nothing"
        case .raise: "raise"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts4.V1.Fleet.Threads.Request.Create {
    public enum IfExists: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case doNothing
        case raise
        case other(String)
    }
}
