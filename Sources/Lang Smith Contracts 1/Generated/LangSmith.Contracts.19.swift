public import Coder
import Form_IETF_RFC_4122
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
public import Lang_Smith_Types_2

extension LangSmithContracts1.V1.Workspaces.Current {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TagKeys: TagKeys.Interface, Sendable {
        public protocol Interface {
            var tagValues: LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues { get }
            func list() async throws(LangSmith.Failure) -> [LangSmith.TagKey]
            func create(_ request: LangSmithContracts1.V1.Workspaces.Current.TagKeys.Request.Create) async throws(LangSmith.Failure) -> LangSmith.TagKey
            func get(tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.TagKey
            func update(
                tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts1.V1.Workspaces.Current.TagKeys.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.TagKey
            func delete(tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys: HTTP.Interface {}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces/current/tag-keys"
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/workspaces/current/tag-keys"
        HTTP.Body.json(LangSmithContracts1.V1.Workspaces.Current.TagKeys.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces/current/tag-keys"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/workspaces/current/tag-keys"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts1.V1.Workspaces.Current.TagKeys.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/workspaces/current/tag-keys"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys {
    public enum Request {}
}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var description: String?

        public init(key: String, description: String? = nil) {
            self.key = key
            self.description = description
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var key: String?
        public var description: String?

        public init(key: String? = nil, description: String? = nil) {
            self.key = key
            self.description = description
        }
    }
}
