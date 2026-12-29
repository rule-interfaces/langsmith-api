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
public import JSON_Macros
public import Lang_Smith_Types

extension LangSmithContracts2.V1.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Splits: Splits.Interface, Sendable {
        public protocol Interface {
            func list(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, _ query: LangSmithContracts2.V1.Datasets.Splits.Request.ListQuery) async throws(LangSmith.Failure) -> [String]
            func replace(
                datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts2.V1.Datasets.Splits.Request.Replace
            ) async throws(LangSmith.Failure) -> [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Splits: HTTP.Interface {}

extension LangSmithContracts2.V1.Datasets.Splits.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "splits"
        HTTP.Query.form(LangSmithContracts2.V1.Datasets.Splits.Request.ListQuery.self)
    }
}

extension LangSmithContracts2.V1.Datasets.Splits.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "splits"
        HTTP.Body.json(LangSmithContracts2.V1.Datasets.Splits.Request.Replace.self)
    }
}

extension LangSmithContracts2.V1.Datasets.Splits {
    public enum Request {}
}

extension LangSmithContracts2.V1.Datasets.Splits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var asOf: LangSmithContracts2.V1.Datasets.Splits.Request.ListQuery.AsOf?

        public init(asOf: LangSmithContracts2.V1.Datasets.Splits.Request.ListQuery.AsOf? = nil) {
            self.asOf = asOf
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Splits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var splitName: String
        public var examples: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var remove: Bool?

        public init(splitName: String, examples: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], remove: Bool? = nil) {
            self.splitName = splitName
            self.examples = examples
            self.remove = remove
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Splits.Request.ListQuery.AsOf {
    public static var fields: LangSmith.Choices<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = LangSmith.read(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields, node) { return .dateTime(value) }
                if let value = LangSmith.read(String.fields, node) { return .text(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields.serialize(value, into: &node)
                case .text(let value): try String.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension LangSmithContracts2.V1.Datasets.Splits.Request.ListQuery {
    public indirect enum AsOf: Hashable, Sendable, Form.Coded {
        case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case text(String)
        case other(String)
    }
}
