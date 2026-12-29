public import JSON
public import JSON_Macros
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentResultsUploadResult: Hashable, Sendable, JSON.Coded {
        public var dataset: LangSmith.Dataset
        public var experiment: LangSmith.TracerSession

        @inline(never)
        public init(dataset: LangSmith.Dataset, experiment: LangSmith.TracerSession) {
            self.dataset = dataset
            self.experiment = experiment
        }
    }
}
