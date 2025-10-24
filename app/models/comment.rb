class Comment
  include MongoMapper::Document

  key :comment_id, Integer
  key :author, String, required: true
  key :content, String, required: true
  key :post_id, ObjectId

  belongs_to :post

  before_create :set_comment_id

  private

  def set_comment_id
    last_comment = Comment.sort(:comment_id.desc).first
    self.comment_id = last_comment ? last_comment.comment_id + 1 : 1
  end
end
