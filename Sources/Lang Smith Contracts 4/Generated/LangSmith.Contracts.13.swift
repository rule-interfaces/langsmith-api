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
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmithContracts4.V1.Platform.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExperimentViewOverrides: ExperimentViewOverrides.Interface, Sendable {
        public protocol Interface {
            func list(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure) -> [LangSmith.ExperimentViewOverridesExperimentViewOverride]
            func create(
                datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Request.Create
            ) async throws(LangSmith.Failure) -> LangSmith.ExperimentViewOverridesExperimentViewOverride
            func get(
                datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(LangSmith.Failure) -> LangSmith.ExperimentViewOverridesExperimentViewOverride
            func update(
                datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Request.Update
            ) async throws(LangSmith.Failure) -> LangSmith.ExperimentViewOverridesExperimentViewOverride
            func delete(datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(LangSmith.Failure)
        }
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides: HTTP.Interface {}

extension LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "experiment-view-overrides"
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api/v1/platform/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "experiment-view-overrides"
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Request.Create.self)
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "api/v1/platform/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "experiment-view-overrides"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "api/v1/platform/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "experiment-view-overrides"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Request.Update.self)
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api/v1/platform/datasets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "experiment-view-overrides"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides {
    public enum Request {}
}

extension LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var columnOverrides: [LangSmith.ExperimentViewOverridesColumnOverride]

        public init(columnOverrides: [LangSmith.ExperimentViewOverridesColumnOverride]) {
            self.columnOverrides = columnOverrides
        }
    }
}

extension LangSmithContracts4.V1.Platform.Datasets.ExperimentViewOverrides.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var columnOverrides: [LangSmith.ExperimentViewOverridesColumnOverride]

        public init(columnOverrides: [LangSmith.ExperimentViewOverridesColumnOverride]) {
            self.columnOverrides = columnOverrides
        }
    }
}
