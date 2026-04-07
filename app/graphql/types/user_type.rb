module Types
  class UserType < Types::BaseObject
    field :id, ID, null: false
    field :email, String, null: false
    field :boards, [ Types::BoardType ], null: false
  end
end
