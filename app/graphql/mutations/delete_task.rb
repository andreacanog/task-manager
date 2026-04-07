module Mutations
  class DeleteTask < BaseMutation
    argument :id, ID, required: true

    field :success, Boolean, null: false
    field :errors, [ String ], null: false

    def resolve(id:)
      user = context[:current_user]

      if user.nil?
        return { success: false, errors: [ "You must be logged in" ] }
      end

      task = Task.find_by(id: id)

      if task.nil?
        return { success: false, errors: [ "Task not found" ] }
      end

      if task.list.board.user_id != user.id
        return { success: false, errors: [ "Not authorized" ] }
      end

      task.destroy
      { success: true, errors: [] }
    end
  end
end
