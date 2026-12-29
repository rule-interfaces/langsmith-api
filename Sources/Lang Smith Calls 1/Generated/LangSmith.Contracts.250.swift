public import Coder
public import IETF_RFC_9562
import Lang_Smith_Contracts_3
public import Lang_Smith_Types
public import Lang_Smith_Types_1
public import Lang_Smith_Types_2

extension LangSmith.Path.V1 {
    public struct FeedbackConfigs: Sendable {
        package let contract: LangSmithContracts.API
    }
}

extension LangSmith.Path.V1 {
    public var feedbackConfigs: LangSmith.Path.V1.FeedbackConfigs { .init(contract: contract) }
}

extension LangSmith.Path.V1.FeedbackConfigs {
    public func list(
        key: [String]? = nil,
        nameContains: String? = nil,
        offset: Int64? = nil,
        limit: Int64? = nil,
        sortByDesc: Bool? = nil,
        readAfterWrite: Bool? = nil,
        isEnforced: Bool? = nil,
        includeAllConfigs: Bool? = nil
    ) async throws(LangSmith.Failure) -> [LangSmith.FeedbackConfigSchema] {
        try await self.contract.v1.feedbackConfigs.list(
            LangSmithContracts3.V1.FeedbackConfigs.Request.ListQuery(
                key: key,
                nameContains: nameContains,
                offset: offset,
                limit: limit,
                sortByDesc: sortByDesc,
                readAfterWrite: readAfterWrite,
                isEnforced: isEnforced,
                includeAllConfigs: includeAllConfigs
            )
        )
    }

    public func create(
        feedbackKey: String,
        feedbackConfig: LangSmith.FeedbackConfig,
        isLowerScoreBetter: Bool? = nil,
        isEnforced: Bool? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.FeedbackConfigSchema {
        try await self.contract.v1.feedbackConfigs.create(
            LangSmithContracts3.V1.FeedbackConfigs.Request.Create(feedbackKey: feedbackKey, feedbackConfig: feedbackConfig, isLowerScoreBetter: isLowerScoreBetter, isEnforced: isEnforced)
        )
    }

    public func update(
        feedbackKey: String,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        feedbackConfig: LangSmith.FeedbackConfig? = nil,
        isLowerScoreBetter: Bool? = nil,
        addCategories: [LangSmith.FeedbackCategory]? = nil,
        removeCategories: [Double]? = nil
    ) async throws(LangSmith.Failure) -> LangSmith.FeedbackConfigSchema {
        try await self.contract.v1.feedbackConfigs.update(
            LangSmithContracts3.V1.FeedbackConfigs.Request.Update(
                feedbackKey: feedbackKey,
                id: id,
                feedbackConfig: feedbackConfig,
                isLowerScoreBetter: isLowerScoreBetter,
                addCategories: addCategories,
                removeCategories: removeCategories
            )
        )
    }

    public func delete(feedbackKey: String? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) async throws(LangSmith.Failure) {
        try await self.contract.v1.feedbackConfigs.delete(LangSmithContracts3.V1.FeedbackConfigs.Request.DeleteQuery(feedbackKey: feedbackKey, id: id))
    }
}
