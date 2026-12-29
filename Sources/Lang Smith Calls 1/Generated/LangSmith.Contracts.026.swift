public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
import JSON
import JSON_IETF_RFC_9562
public import Lang_Smith_Types

extension LangSmithContracts.API.V2.Runs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rules: Rules.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts.API.V2.Runs.Rules.Request.ListQuery) async throws(LangSmith.Failure) -> LangSmith.RulesListResponse
        }
    }
}

extension LangSmithContracts.API.V2.Runs.Rules: HTTP.Interface {}

extension LangSmithContracts.API.V2.Runs.Rules.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v2/runs/rules"
        HTTP.Query.form(LangSmithContracts.API.V2.Runs.Rules.Request.ListQuery.self)
    }
}

extension LangSmithContracts.API.V2.Runs.Rules {
    public enum Request {}
}

extension LangSmithContracts.API.V2.Runs.Rules.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var pageSize: Int64?
        public var cursor: String?
        public var projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var type: LangSmithContracts.API.V2.Runs.Rules.Request.ListQuery.TypeValue?
        public var nameContains: String?
        public var id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var evaluatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var includeBackfillProgress: Bool?

        public init(
            pageSize: Int64? = nil,
            cursor: String? = nil,
            projectId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            type: LangSmithContracts.API.V2.Runs.Rules.Request.ListQuery.TypeValue? = nil,
            nameContains: String? = nil,
            id: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            evaluatorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tagValueId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            includeBackfillProgress: Bool? = nil
        ) {
            self.pageSize = pageSize
            self.cursor = cursor
            self.projectId = projectId
            self.datasetId = datasetId
            self.type = type
            self.nameContains = nameContains
            self.id = id
            self.evaluatorId = evaluatorId
            self.tagValueId = tagValueId
            self.includeBackfillProgress = includeBackfillProgress
        }
    }
}

extension LangSmithContracts.API.V2.Runs.Rules.Request.ListQuery.TypeValue {
    public var description: String { rawValue }
}

extension LangSmithContracts.API.V2.Runs.Rules.Request.ListQuery {
    public enum TypeValue: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case project = "PROJECT"
        case dataset = "DATASET"
    }
}
