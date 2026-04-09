module Types
  class TaskType < Types::BaseObject
    field :id, ID, null: false
    field :title, String, null: false
    field :description, String, null: true
    field :position, Integer, null: false
    field :completed, Boolean, null: false
    field :due_date, String, null: true
  end
end
