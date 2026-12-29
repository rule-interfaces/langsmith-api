public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RunsRun: Hashable, Sendable, JSON.Coded {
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
        public var runType: LangSmith.RunsRun.RunType?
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
            runType: LangSmith.RunsRun.RunType? = nil,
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

extension LangSmith.RunsRun.RunType {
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

extension LangSmith.RunsRun {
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
