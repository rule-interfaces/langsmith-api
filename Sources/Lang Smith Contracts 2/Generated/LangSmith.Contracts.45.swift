public import Coder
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
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Runs: Runs.Interface, Sendable {
        public protocol Interface {
            var rules: LangSmithContracts2.V1.Runs.Rules { get }
            var threads: LangSmithContracts2.V1.Runs.Threads { get }
            var share: LangSmithContracts2.V1.Runs.Share { get }
            var query: LangSmithContracts2.V1.Runs.Query { get }
            var generateQuery: LangSmithContracts2.V1.Runs.GenerateQuery { get }
            var stats: LangSmithContracts2.V1.Runs.Stats { get }
            var batch: LangSmithContracts2.V1.Runs.Batch { get }
            var multipart: LangSmithContracts2.V1.Runs.Multipart { get }
            var group: LangSmithContracts2.V1.Runs.Group { get }
            var delete: LangSmithContracts2.V1.Runs.Delete { get }
            var experiments: LangSmithContracts2.V1.Runs.Experiments { get }
            func get(runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts2.V1.Runs.Request.GetQuery) async throws(LangSmith.Failure) -> LangSmith.Run
            func update(runId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ request: LangSmithContracts2.V1.Runs.Request.Update) async throws(LangSmith.Failure) -> [String: String]
            func create(_ request: LangSmithContracts2.V1.Runs.Request.Create) async throws(LangSmith.Failure) -> [String: String]
        }
    }
}

extension LangSmithContracts2.V1.Runs: HTTP.Interface {}

extension LangSmithContracts2.V1.Runs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("api/v1/runs/rules")
        "api/v1/runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Query.form(LangSmithContracts2.V1.Runs.Request.GetQuery.self)
    }
}

extension LangSmithContracts2.V1.Runs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/runs"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts2.V1.Runs.Request.Update.self)
    }
}

extension LangSmithContracts2.V1.Runs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/runs"
        HTTP.Body.json(LangSmithContracts2.V1.Runs.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.Runs {
    public enum Request {}
}

extension LangSmithContracts2.V1.Runs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var excludeS3StoredAttributes: Bool?
        public var excludeSerialized: Bool?
        public var includeMessages: Bool?

        public init(
            sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            startTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            excludeS3StoredAttributes: Bool? = nil,
            excludeSerialized: Bool? = nil,
            includeMessages: Bool? = nil
        ) {
            self.sessionId = sessionId
            self.startTime = startTime
            self.excludeS3StoredAttributes = excludeS3StoredAttributes
            self.excludeSerialized = excludeSerialized
            self.includeMessages = includeMessages
        }
    }
}

extension LangSmithContracts2.V1.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var dottedOrder: String?
        public var endTime: String?
        public var error: String?
        public var events: [JSON]?
        public var extra: JSON?
        public var id: String?
        public var inputAttachments: JSON?
        public var inputs: JSON?
        public var name: String?
        public var outputAttachments: JSON?
        public var outputs: JSON?
        public var parentRunId: String?
        public var referenceExampleId: String?
        public var runType: LangSmithContracts2.V1.Runs.Request.Update.RunType?
        public var serialized: JSON?
        public var sessionId: String?
        public var sessionName: String?
        public var startTime: String?
        public var status: String?
        public var tags: [String]?
        public var traceId: String?

        public init(
            address: String? = nil,
            dottedOrder: String? = nil,
            endTime: String? = nil,
            error: String? = nil,
            events: [JSON]? = nil,
            extra: JSON? = nil,
            id: String? = nil,
            inputAttachments: JSON? = nil,
            inputs: JSON? = nil,
            name: String? = nil,
            outputAttachments: JSON? = nil,
            outputs: JSON? = nil,
            parentRunId: String? = nil,
            referenceExampleId: String? = nil,
            runType: LangSmithContracts2.V1.Runs.Request.Update.RunType? = nil,
            serialized: JSON? = nil,
            sessionId: String? = nil,
            sessionName: String? = nil,
            startTime: String? = nil,
            status: String? = nil,
            tags: [String]? = nil,
            traceId: String? = nil
        ) {
            self.address = address
            self.dottedOrder = dottedOrder
            self.endTime = endTime
            self.error = error
            self.events = events
            self.extra = extra
            self.id = id
            self.inputAttachments = inputAttachments
            self.inputs = inputs
            self.name = name
            self.outputAttachments = outputAttachments
            self.outputs = outputs
            self.parentRunId = parentRunId
            self.referenceExampleId = referenceExampleId
            self.runType = runType
            self.serialized = serialized
            self.sessionId = sessionId
            self.sessionName = sessionName
            self.startTime = startTime
            self.status = status
            self.tags = tags
            self.traceId = traceId
        }
    }
}

extension LangSmithContracts2.V1.Runs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var dottedOrder: String?
        public var endTime: String?
        public var error: String?
        public var events: [JSON]?
        public var extra: JSON?
        public var id: String?
        public var inputAttachments: JSON?
        public var inputs: JSON?
        public var name: String?
        public var outputAttachments: JSON?
        public var outputs: JSON?
        public var parentRunId: String?
        public var referenceExampleId: String?
        public var runType: LangSmithContracts2.V1.Runs.Request.Create.RunType?
        public var serialized: JSON?
        public var sessionId: String?
        public var sessionName: String?
        public var startTime: String?
        public var status: String?
        public var tags: [String]?
        public var traceId: String?

        public init(
            address: String? = nil,
            dottedOrder: String? = nil,
            endTime: String? = nil,
            error: String? = nil,
            events: [JSON]? = nil,
            extra: JSON? = nil,
            id: String? = nil,
            inputAttachments: JSON? = nil,
            inputs: JSON? = nil,
            name: String? = nil,
            outputAttachments: JSON? = nil,
            outputs: JSON? = nil,
            parentRunId: String? = nil,
            referenceExampleId: String? = nil,
            runType: LangSmithContracts2.V1.Runs.Request.Create.RunType? = nil,
            serialized: JSON? = nil,
            sessionId: String? = nil,
            sessionName: String? = nil,
            startTime: String? = nil,
            status: String? = nil,
            tags: [String]? = nil,
            traceId: String? = nil
        ) {
            self.address = address
            self.dottedOrder = dottedOrder
            self.endTime = endTime
            self.error = error
            self.events = events
            self.extra = extra
            self.id = id
            self.inputAttachments = inputAttachments
            self.inputs = inputs
            self.name = name
            self.outputAttachments = outputAttachments
            self.outputs = outputs
            self.parentRunId = parentRunId
            self.referenceExampleId = referenceExampleId
            self.runType = runType
            self.serialized = serialized
            self.sessionId = sessionId
            self.sessionName = sessionName
            self.startTime = startTime
            self.status = status
            self.tags = tags
            self.traceId = traceId
        }
    }
}

extension LangSmithContracts2.V1.Runs.Request.Update.RunType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tool": .tool
            case "chain": .chain
            case "llm": .llm
            case "retriever": .retriever
            case "embedding": .embedding
            case "prompt": .prompt
            case "parser": .parser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tool: "tool"
        case .chain: "chain"
        case .llm: "llm"
        case .retriever: "retriever"
        case .embedding: "embedding"
        case .prompt: "prompt"
        case .parser: "parser"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts2.V1.Runs.Request.Update {
    public enum RunType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tool
        case chain
        case llm
        case retriever
        case embedding
        case prompt
        case parser
        case other(String)
    }
}

extension LangSmithContracts2.V1.Runs.Request.Create.RunType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tool": .tool
            case "chain": .chain
            case "llm": .llm
            case "retriever": .retriever
            case "embedding": .embedding
            case "prompt": .prompt
            case "parser": .parser
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tool: "tool"
        case .chain: "chain"
        case .llm: "llm"
        case .retriever: "retriever"
        case .embedding: "embedding"
        case .prompt: "prompt"
        case .parser: "parser"
        case .other(let value): value
        }
    }
}

extension LangSmithContracts2.V1.Runs.Request.Create {
    public enum RunType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tool
        case chain
        case llm
        case retriever
        case embedding
        case prompt
        case parser
        case other(String)
    }
}
