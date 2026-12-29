public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Dataset: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var sessionCount: Int64
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var inputsSchemaDefinition: JSON?
        public var outputsSchemaDefinition: JSON?
        public var externallyManaged: Bool?
        public var transformations: [LangSmith.DatasetTransformation]?
        public var dataType: LangSmith.Dataset.DataType?
        public var exampleCount: Int64?
        public var lastSessionStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: JSON?
        public var baselineExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            name: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            tenantId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            sessionCount: Int64,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            inputsSchemaDefinition: JSON? = nil,
            outputsSchemaDefinition: JSON? = nil,
            externallyManaged: Bool? = nil,
            transformations: [LangSmith.DatasetTransformation]? = nil,
            dataType: LangSmith.Dataset.DataType? = nil,
            exampleCount: Int64? = nil,
            lastSessionStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: JSON? = nil,
            baselineExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.name = name
            self.id = id
            self.tenantId = tenantId
            self.sessionCount = sessionCount
            self.modifiedAt = modifiedAt
            self.description = description
            self.createdAt = createdAt
            self.inputsSchemaDefinition = inputsSchemaDefinition
            self.outputsSchemaDefinition = outputsSchemaDefinition
            self.externallyManaged = externallyManaged
            self.transformations = transformations
            self.dataType = dataType
            self.exampleCount = exampleCount
            self.lastSessionStartTime = lastSessionStartTime
            self.metadata = metadata
            self.baselineExperimentId = baselineExperimentId
        }
    }
}

extension LangSmith.Dataset.DataType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "kv": .kv
            case "llm": .llm
            case "chat": .chat
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .kv: "kv"
        case .llm: "llm"
        case .chat: "chat"
        case .other(let value): value
        }
    }
}

extension LangSmith.Dataset {
    public enum DataType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case kv
        case llm
        case chat
        case other(String)
    }
}
