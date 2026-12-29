public import Coder
public import HTTP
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
    public struct Clone: Clone.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(_ request: LangSmithContracts2.V1.Datasets.Clone.RequestValues.CallAsFunction) async throws(LangSmith.Failure) -> [JSON]
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Clone: HTTP.Interface {}

extension LangSmithContracts2.V1.Datasets.Clone.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/datasets/clone"
        HTTP.Body.json(LangSmithContracts2.V1.Datasets.Clone.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts2.V1.Datasets.Clone {
    public enum RequestValues {}
}

extension LangSmithContracts2.V1.Datasets.Clone.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var targetDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var sourceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var asOf: LangSmithContracts2.V1.Datasets.Clone.RequestValues.CallAsFunction.AsOf?
        public var examples: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var split: LangSmithContracts2.V1.Datasets.Clone.RequestValues.CallAsFunction.Split?
        public var tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            targetDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            sourceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            asOf: LangSmithContracts2.V1.Datasets.Clone.RequestValues.CallAsFunction.AsOf? = nil,
            examples: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            split: LangSmithContracts2.V1.Datasets.Clone.RequestValues.CallAsFunction.Split? = nil,
            tagValueIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.targetDatasetId = targetDatasetId
            self.sourceDatasetId = sourceDatasetId
            self.asOf = asOf
            self.examples = examples
            self.split = split
            self.tagValueIds = tagValueIds
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Clone.RequestValues.CallAsFunction.AsOf {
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

extension LangSmithContracts2.V1.Datasets.Clone.RequestValues.CallAsFunction.Split {
    public static var coder: LangSmith.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension LangSmithContracts2.V1.Datasets.Clone.RequestValues.CallAsFunction {
    public enum AsOf: Hashable, Sendable, JSON.Coded {
        indirect case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        indirect case text(String)
        case other(JSON)
    }
}

extension LangSmithContracts2.V1.Datasets.Clone.RequestValues.CallAsFunction {
    public enum Split: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case list([String])
        case other(JSON)
    }
}
