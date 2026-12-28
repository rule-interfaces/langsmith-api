public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension LangSmith {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Comment: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var commentOn: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var content: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var numSubComments: Int64
        public var numLikes: Int64
        public var commentBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var commentByName: String?
        public var likedByAuthUser: Bool?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            commentOn: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            content: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            numSubComments: Int64,
            numLikes: Int64,
            commentBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            parentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            commentByName: String? = nil,
            likedByAuthUser: Bool? = nil
        ) {
            self.id = id
            self.commentOn = commentOn
            self.content = content
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.numSubComments = numSubComments
            self.numLikes = numLikes
            self.commentBy = commentBy
            self.parentId = parentId
            self.commentByName = commentByName
            self.likedByAuthUser = likedByAuthUser
        }
    }
}
