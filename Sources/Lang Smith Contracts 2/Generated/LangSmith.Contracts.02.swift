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
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts2.V1.Examples {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(_ request: [LangSmithContracts2.V1.Examples.Bulk.Request.CreateBody]) async throws(LangSmith.Failure) -> [LangSmith.Example]
            func update(_ request: [LangSmith.ExampleUpdateWithID]) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.Examples.Bulk: HTTP.Interface {}

extension LangSmithContracts2.V1.Examples.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/examples/bulk"
        HTTP.Body.json([LangSmithContracts2.V1.Examples.Bulk.Request.CreateBody].self)
    }
}

extension LangSmithContracts2.V1.Examples.Bulk.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/examples/bulk"
        HTTP.Body.json([LangSmith.ExampleUpdateWithID].self)
    }
}

extension LangSmithContracts2.V1.Examples.Bulk {
    public enum Request {}
}

extension LangSmithContracts2.V1.Examples.Bulk.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBody: Hashable, Sendable, JSON.Coded {
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var outputs: JSON?
        public var sourceRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sourceSessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sourceRunStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sourceTraceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var metadata: JSON?
        public var inputs: JSON?
        public var split: LangSmithContracts2.V1.Examples.Bulk.Request.CreateBody.Split?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var useSourceRunIo: Bool?
        public var useSourceRunAttachments: [String]?
        public var useLegacyMessageFormat: Bool?
        public var createdAt: String?
        public var referenceOutputs: JSON?

        public init(
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            outputs: JSON? = nil,
            sourceRunId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceSessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sourceRunStartTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sourceTraceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            metadata: JSON? = nil,
            inputs: JSON? = nil,
            split: LangSmithContracts2.V1.Examples.Bulk.Request.CreateBody.Split? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            useSourceRunIo: Bool? = nil,
            useSourceRunAttachments: [String]? = nil,
            useLegacyMessageFormat: Bool? = nil,
            createdAt: String? = nil,
            referenceOutputs: JSON? = nil
        ) {
            self.datasetId = datasetId
            self.outputs = outputs
            self.sourceRunId = sourceRunId
            self.sourceSessionId = sourceSessionId
            self.sourceRunStartTime = sourceRunStartTime
            self.sourceTraceId = sourceTraceId
            self.metadata = metadata
            self.inputs = inputs
            self.split = split
            self.id = id
            self.useSourceRunIo = useSourceRunIo
            self.useSourceRunAttachments = useSourceRunAttachments
            self.useLegacyMessageFormat = useLegacyMessageFormat
            self.createdAt = createdAt
            self.referenceOutputs = referenceOutputs
        }
    }
}

extension LangSmithContracts2.V1.Examples.Bulk.Request.CreateBody.Split {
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

extension LangSmithContracts2.V1.Examples.Bulk.Request.CreateBody {
    public enum Split: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case text(String)
        case other(JSON)
    }
}
