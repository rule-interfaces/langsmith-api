public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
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
public import Lang_Smith_Types_1

extension LangSmithContracts2.V1.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tags: Tags.Interface, Sendable {
        public protocol Interface {
            func replace(
                datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts2.V1.Datasets.Tags.Request.Replace
            ) async throws(LangSmith.Failure) -> LangSmith.DatasetVersion
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Tags: HTTP.Interface {}

extension LangSmithContracts2.V1.Datasets.Tags.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "api/v1/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "tags"
        HTTP.Body.json(LangSmithContracts2.V1.Datasets.Tags.Request.Replace.self)
    }
}

extension LangSmithContracts2.V1.Datasets.Tags {
    public enum Request {}
}

extension LangSmithContracts2.V1.Datasets.Tags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var asOf: LangSmithContracts2.V1.Datasets.Tags.Request.Replace.AsOf
        public var tag: String

        public init(asOf: LangSmithContracts2.V1.Datasets.Tags.Request.Replace.AsOf, tag: String) {
            self.asOf = asOf
            self.tag = tag
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Tags.Request.Replace.AsOf {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .dateTime(try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts2.V1.Datasets.Tags.Request.Replace {
    public enum AsOf: Hashable, Sendable, JSON.Coded {
        indirect case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case text(String)
        case other(JSON)
    }
}
