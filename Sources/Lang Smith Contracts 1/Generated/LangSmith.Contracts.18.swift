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

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TagValues: TagValues.Interface, Sendable {
        public protocol Interface {
            func list(tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> [LangSmith.TagValue]
            func create(
                tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Request.Create
            ) async throws(LangSmith.Failure) -> LangSmith.TagValue
            func get(tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> LangSmith.TagValue
            func update(
                tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.TagValue
            func delete(tagKeyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, tagValueId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues: HTTP.Interface {}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces/current/tag-keys"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "tag-values"
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/workspaces/current/tag-keys"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "tag-values"
        HTTP.Body.json(LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Request.Create.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/workspaces/current/tag-keys"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "tag-values"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/workspaces/current/tag-keys"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "tag-values"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Request.Update.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/workspaces/current/tag-keys"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "tag-values"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues {
    public enum Request {}
}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var description: String?

        public init(value: String, description: String? = nil) {
            self.value = value
            self.description = description
        }
    }
}

extension LangSmithContracts1.V1.Workspaces.Current.TagKeys.TagValues.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: String?
        public var description: String?

        public init(value: String? = nil, description: String? = nil) {
            self.value = value
            self.description = description
        }
    }
}
