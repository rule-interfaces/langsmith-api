public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types_1

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExampleUpdateWithID: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var inputs: JSON?
        public var outputs: JSON?
        public var attachmentsOperations: LangSmith.AttachmentsOperations?
        public var metadata: JSON?
        public var split: LangSmith.ExampleUpdateWithID.Split?
        public var overwrite: Bool?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            inputs: JSON? = nil,
            outputs: JSON? = nil,
            attachmentsOperations: LangSmith.AttachmentsOperations? = nil,
            metadata: JSON? = nil,
            split: LangSmith.ExampleUpdateWithID.Split? = nil,
            overwrite: Bool? = nil
        ) {
            self.id = id
            self.datasetId = datasetId
            self.inputs = inputs
            self.outputs = outputs
            self.attachmentsOperations = attachmentsOperations
            self.metadata = metadata
            self.split = split
            self.overwrite = overwrite
        }
    }
}

extension LangSmith.ExampleUpdateWithID.Split {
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

extension LangSmith.ExampleUpdateWithID {
    public enum Split: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case text(String)
        case other(JSON)
    }
}
