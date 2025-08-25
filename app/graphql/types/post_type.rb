class Types::PostType < Types::BaseObject
    field :user, Types::UserType, null: false
    field :body, String, null: false


     field :comments, [Types::CommentType], null: true
    
     def post_comments
        Comment.where(post_id: object.id)
    end
  end