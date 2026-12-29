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
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts3.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeedbackConfigs: FeedbackConfigs.Interface, Sendable {
        public protocol Interface {
            func list(_ query: LangSmithContracts3.V1.FeedbackConfigs.Request.ListQuery) async throws(LangSmith.Failure) -> [LangSmith.FeedbackConfigSchema]
            func create(_ request: LangSmithContracts3.V1.FeedbackConfigs.Request.Create) async throws(LangSmith.Failure) -> LangSmith.FeedbackConfigSchema
            func update(_ request: LangSmithContracts3.V1.FeedbackConfigs.Request.Update) async throws(LangSmith.Failure) -> LangSmith.FeedbackConfigSchema
            func delete(_ query: LangSmithContracts3.V1.FeedbackConfigs.Request.DeleteQuery) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts3.V1.FeedbackConfigs: HTTP.Interface {}

extension LangSmithContracts3.V1.FeedbackConfigs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/feedback-configs"
        HTTP.Query.form(LangSmithContracts3.V1.FeedbackConfigs.Request.ListQuery.self)
    }
}

extension LangSmithContracts3.V1.FeedbackConfigs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/feedback-configs"
        HTTP.Body.json(LangSmithContracts3.V1.FeedbackConfigs.Request.Create.self)
    }
}

extension LangSmithContracts3.V1.FeedbackConfigs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/feedback-configs"
        HTTP.Body.json(LangSmithContracts3.V1.FeedbackConfigs.Request.Update.self)
    }
}

extension LangSmithContracts3.V1.FeedbackConfigs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/feedback-configs"
        HTTP.Query.form(LangSmithContracts3.V1.FeedbackConfigs.Request.DeleteQuery.self)
    }
}

extension LangSmithContracts3.V1.FeedbackConfigs {
    public enum Request {}
}

extension LangSmithContracts3.V1.FeedbackConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var key: [String]?
        public var nameContains: String?
        public var offset: Int64?
        public var limit: Int64?
        public var sortByDesc: Bool?
        public var readAfterWrite: Bool?
        public var isEnforced: Bool?
        public var includeAllConfigs: Bool?

        public init(
            key: [String]? = nil,
            nameContains: String? = nil,
            offset: Int64? = nil,
            limit: Int64? = nil,
            sortByDesc: Bool? = nil,
            readAfterWrite: Bool? = nil,
            isEnforced: Bool? = nil,
            includeAllConfigs: Bool? = nil
        ) {
            self.key = key
            self.nameContains = nameContains
            self.offset = offset
            self.limit = limit
            self.sortByDesc = sortByDesc
            self.readAfterWrite = readAfterWrite
            self.isEnforced = isEnforced
            self.includeAllConfigs = includeAllConfigs
        }
    }
}

extension LangSmithContracts3.V1.FeedbackConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var feedbackKey: String
        public var feedbackConfig: LangSmith.FeedbackConfig
        public var isLowerScoreBetter: Bool?
        public var isEnforced: Bool?

        public init(feedbackKey: String, feedbackConfig: LangSmith.FeedbackConfig, isLowerScoreBetter: Bool? = nil, isEnforced: Bool? = nil) {
            self.feedbackKey = feedbackKey
            self.feedbackConfig = feedbackConfig
            self.isLowerScoreBetter = isLowerScoreBetter
            self.isEnforced = isEnforced
        }
    }
}

extension LangSmithContracts3.V1.FeedbackConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var feedbackKey: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var feedbackConfig: LangSmith.FeedbackConfig?
        public var isLowerScoreBetter: Bool?
        public var addCategories: [LangSmith.FeedbackCategory]?
        public var removeCategories: [Double]?

        public init(
            feedbackKey: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            feedbackConfig: LangSmith.FeedbackConfig? = nil,
            isLowerScoreBetter: Bool? = nil,
            addCategories: [LangSmith.FeedbackCategory]? = nil,
            removeCategories: [Double]? = nil
        ) {
            self.feedbackKey = feedbackKey
            self.id = id
            self.feedbackConfig = feedbackConfig
            self.isLowerScoreBetter = isLowerScoreBetter
            self.addCategories = addCategories
            self.removeCategories = removeCategories
        }
    }
}

extension LangSmithContracts3.V1.FeedbackConfigs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var feedbackKey: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(feedbackKey: String? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.feedbackKey = feedbackKey
            self.id = id
        }
    }
}
