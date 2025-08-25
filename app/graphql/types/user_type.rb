class Types::UserType < Types::BaseObject
    field :id, ID, null: false
    field :first_name, String, null: false
    field :last_name, String, null: false
    field :street, String, null: false
    field :number, Integer, null: false
    field :city, String, null: false
    field :postcode, Integer, null: false
    field :country, String, null: false

    field :posts, [Types::PostType], null: true
  end