module Types
  class BoardType < Types::BaseObject
    field :id, ID, null: false
    field :title, String, null: false
    field :user, Types::UserType, null: false
    field :lists, [ Types::ListType ], null: false

    def lists
      object.lists.order(:position)
    end
  end
end
