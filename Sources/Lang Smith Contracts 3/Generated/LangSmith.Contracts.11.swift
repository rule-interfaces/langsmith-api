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

extension LangSmithContracts3.V1.Charts.Section {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Clone: Clone.Interface, Sendable {
        public protocol Interface {
            func callAsFunction(
                _ query: LangSmithContracts3.V1.Charts.Section.Clone.RequestValues.CallAsFunctionQuery,
                _ request: LangSmithContracts3.V1.Charts.Section.Clone.RequestValues.CallAsFunction
            ) async throws(LangSmith.Failure) -> LangSmith.CustomChartsSectionResponse
        }
    }
}

extension LangSmithContracts3.V1.Charts.Section.Clone: HTTP.Interface {}

extension LangSmithContracts3.V1.Charts.Section.Clone.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/charts/section/clone"
        HTTP.Query.form(LangSmithContracts3.V1.Charts.Section.Clone.RequestValues.CallAsFunctionQuery.self)
        HTTP.Body.json(LangSmithContracts3.V1.Charts.Section.Clone.RequestValues.CallAsFunction.self)
    }
}

extension LangSmithContracts3.V1.Charts.Section.Clone {
    public enum RequestValues {}
}

extension LangSmithContracts3.V1.Charts.Section.Clone.RequestValues {
    @Form(keys: .snake, arrays: .repeated)
    public struct CallAsFunctionQuery: Hashable, Sendable, Form.Coded {
        public var accessScope: LangSmithContracts3.V1.Charts.Section.Clone.RequestValues.CallAsFunctionQuery.AccessScope?

        public init(accessScope: LangSmithContracts3.V1.Charts.Section.Clone.RequestValues.CallAsFunctionQuery.AccessScope? = nil) {
            self.accessScope = accessScope
        }
    }
}

extension LangSmithContracts3.V1.Charts.Section.Clone.RequestValues {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CallAsFunction: Hashable, Sendable, JSON.Coded {
        public var sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(sectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, sessionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.sectionId = sectionId
            self.sessionId = sessionId
        }
    }
}

extension LangSmithContracts3.V1.Charts.Section.Clone.RequestValues.CallAsFunctionQuery.AccessScope {
    public var description: String { rawValue }
}

extension LangSmithContracts3.V1.Charts.Section.Clone.RequestValues.CallAsFunctionQuery {
    public enum AccessScope: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case organization
        case workspace
    }
}
