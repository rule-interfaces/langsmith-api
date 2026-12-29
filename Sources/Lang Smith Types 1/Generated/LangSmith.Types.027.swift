public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExampleValidationResult: Hashable, Sendable, JSON.Coded {
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var inputs: JSON?
        public var outputs: JSON?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: JSON?
        public var sourceRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var split: LangSmith.ExampleValidationResult.Split?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var useSourceRunIo: Bool?
        public var overwrite: Bool?

        public init(
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            inputs: JSON? = nil,
            outputs: JSON? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: JSON? = nil,
            sourceRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            split: LangSmith.ExampleValidationResult.Split? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            useSourceRunIo: Bool? = nil,
            overwrite: Bool? = nil
        ) {
            self.datasetId = datasetId
            self.inputs = inputs
            self.outputs = outputs
            self.createdAt = createdAt
            self.metadata = metadata
            self.sourceRunId = sourceRunId
            self.split = split
            self.id = id
            self.useSourceRunIo = useSourceRunIo
            self.overwrite = overwrite
        }
    }
}

extension LangSmith.ExampleValidationResult.Split {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmith.ExampleValidationResult {
    public enum Split: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case text(String)
        case other(JSON)
    }
}
