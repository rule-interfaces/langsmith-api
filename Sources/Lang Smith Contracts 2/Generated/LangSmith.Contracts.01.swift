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

extension LangSmithContracts2.V1.Examples {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Count: Count.Interface, Sendable {
        public protocol Interface {
            func get(_ query: LangSmithContracts2.V1.Examples.Count.Request.GetQuery) async throws(LangSmith.Failure) -> Int64
        }
    }
}

extension LangSmithContracts2.V1.Examples.Count: HTTP.Interface {}

extension LangSmithContracts2.V1.Examples.Count.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/examples/count"
        HTTP.Query.form(LangSmithContracts2.V1.Examples.Count.Request.GetQuery.self)
    }
}

extension LangSmithContracts2.V1.Examples.Count {
    public enum Request {}
}

extension LangSmithContracts2.V1.Examples.Count.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var asOf: LangSmithContracts2.V1.Examples.Count.Request.GetQuery.AsOf?
        public var metadata: String?
        public var fullTextContains: [String]?
        public var splits: [String]?
        public var dataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var filter: String?

        public init(
            id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            asOf: LangSmithContracts2.V1.Examples.Count.Request.GetQuery.AsOf? = nil,
            metadata: String? = nil,
            fullTextContains: [String]? = nil,
            splits: [String]? = nil,
            dataset: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            filter: String? = nil
        ) {
            self.id = id
            self.asOf = asOf
            self.metadata = metadata
            self.fullTextContains = fullTextContains
            self.splits = splits
            self.dataset = dataset
            self.filter = filter
        }
    }
}

extension LangSmithContracts2.V1.Examples.Count.Request.GetQuery.AsOf {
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

extension LangSmithContracts2.V1.Examples.Count.Request.GetQuery {
    public indirect enum AsOf: Hashable, Sendable, Form.Coded {
        case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case text(String)
        case other(String)
    }
}
