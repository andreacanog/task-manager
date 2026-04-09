module Mutations
  class UpdateTask < BaseMutation
    argument :id, ID, required: true
    argument :title, String, required: false
    argument :description, String, required: false
    argument :completed, Boolean, required: false
    argument :due_date, String, required: false

    field :task, Types::TaskType, null: true
    field :errors, [ String ], null: false

    def resolve(id:, title: nil, description: nil, completed: nil, due_date: nil)
      user = context[:current_user]

      if user.nil?
        return { task: nil, errors: [ "You must be logged in" ] }
      end

      task = Task.find_by(id: id)

      if task.nil?
        return { task: nil, errors: [ "Task not found" ] }
      end

      if task.list.board.user_id != user.id
        return { task: nil, errors: [ "Not authorized" ] }
      end

      task.title = title if title
      task.description = description if description
      task.completed = completed unless completed.nil?
      task.due_date = due_date if due_date

      if task.save
        { task: task, errors: [] }
      else
        { task: nil, errors: task.errors.full_messages }
      end
    end
  end
end
