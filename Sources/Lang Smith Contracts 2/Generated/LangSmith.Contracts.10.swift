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
import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import Lang_Smith_Types
public import Lang_Smith_Types_1

extension LangSmithContracts2.V1.Datasets.Versions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Diff: Diff.Interface, Sendable {
        public protocol Interface {
            func get(
                datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: LangSmithContracts2.V1.Datasets.Versions.Diff.Request.GetQuery
            ) async throws(LangSmith.Failure) -> LangSmith.DatasetDiffInfo
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Versions.Diff: HTTP.Interface {}

extension LangSmithContracts2.V1.Datasets.Versions.Diff.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "versions/diff"
        HTTP.Query.form(LangSmithContracts2.V1.Datasets.Versions.Diff.Request.GetQuery.self)
    }
}

extension LangSmithContracts2.V1.Datasets.Versions.Diff {
    public enum Request {}
}

extension LangSmithContracts2.V1.Datasets.Versions.Diff.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fromVersion: LangSmithContracts2.V1.Datasets.Versions.Diff.Request.GetQuery.FromVersion
        public var toVersion: LangSmithContracts2.V1.Datasets.Versions.Diff.Request.GetQuery.ToVersion

        public init(fromVersion: LangSmithContracts2.V1.Datasets.Versions.Diff.Request.GetQuery.FromVersion, toVersion: LangSmithContracts2.V1.Datasets.Versions.Diff.Request.GetQuery.ToVersion) {
            self.fromVersion = fromVersion
            self.toVersion = toVersion
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Versions.Diff.Request.GetQuery.FromVersion {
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

extension LangSmithContracts2.V1.Datasets.Versions.Diff.Request.GetQuery.ToVersion {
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

extension LangSmithContracts2.V1.Datasets.Versions.Diff.Request.GetQuery {
    public indirect enum FromVersion: Hashable, Sendable, Form.Coded {
        case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case text(String)
        case other(String)
    }
}

extension LangSmithContracts2.V1.Datasets.Versions.Diff.Request.GetQuery {
    public indirect enum ToVersion: Hashable, Sendable, Form.Coded {
        case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case text(String)
        case other(String)
    }
}
