module Mutations
  class CreateTask < BaseMutation
    argument :title, String, required: true
    argument :description, String, required: false
    argument :list_id, ID, required: true

    field :task, Types::TaskType, null: true
    field :errors, [ String ], null: false

    def resolve(title:, list_id:, description: nil)
      user = context[:current_user]

      if user.nil?
        return { task: nil, errors: [ "You must be logged in" ] }
      end

      list = List.find_by(id: list_id)

      if list.nil?
        return { task: nil, errors: [ "List not found" ] }
      end

      if list.board.user_id != user.id
        return { task: nil, errors: [ "Not authorized" ] }
      end

      position = list.tasks.count + 1
      task = Task.new(title: title, description: description, list: list, position: position, completed: false)

      if task.save
        { task: task, errors: [] }
      else
        { task: nil, errors: task.errors.full_messages }
      end
    end
  end
end
