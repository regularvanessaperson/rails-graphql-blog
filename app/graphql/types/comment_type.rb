class Types::CommentType < Types::BaseObject
  description "One comment on a post"

  field :post, Types::PostType, null: false
  field :body, String, null: false

  def post_id
    object.post
  end
end