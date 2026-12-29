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
    public struct Comparative: Comparative.Interface, Sendable {
        public protocol Interface {
            func create(_ request: LangSmithContracts2.V1.Datasets.Comparative.Request.Create) async throws(LangSmith.Failure) -> LangSmith.ComparativeExperimentBase
            func delete(comparativeExperimentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> JSON
        }
    }
}

extension LangSmithContracts2.V1.Datasets.Comparative: HTTP.Interface {}

extension LangSmithContracts2.V1.Datasets.Comparative.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/datasets/comparative"
        HTTP.Body.json(LangSmithContracts2.V1.Datasets.Comparative.Request.Create.self)
    }
}

extension LangSmithContracts2.V1.Datasets.Comparative.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/datasets/comparative"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts2.V1.Datasets.Comparative {
    public enum Request {}
}

extension LangSmithContracts2.V1.Datasets.Comparative.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var experimentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var description: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var extra: JSON?

        public init(
            experimentIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            description: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            referenceDatasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            extra: JSON? = nil
        ) {
            self.experimentIds = experimentIds
            self.id = id
            self.name = name
            self.description = description
            self.createdAt = createdAt
            self.modifiedAt = modifiedAt
            self.referenceDatasetId = referenceDatasetId
            self.extra = extra
        }
    }
}
