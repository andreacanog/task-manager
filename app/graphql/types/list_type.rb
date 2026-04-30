module Types
  class ListType < Types::BaseObject
    field :id, ID, null: false
    field :title, String, null: false
    field :position, Integer, null: false
    field :tasks, [ Types::TaskType ], null: false

    def tasks
      object.tasks.order(:position)
    end
  end
end
