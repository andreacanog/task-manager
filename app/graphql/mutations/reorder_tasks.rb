module Mutations
    class ReorderTasks < BaseMutation
        argument :list_id, ID, required: true
        argument :task_ids, [ ID ], required: true

        field :tasks, [ Types::TaskType ], null: false
        field :errors, [ String ], null: false

        def resolve(list_id:, task_ids:)
            user = context[:current_user]

            if user.nil?
                return { tasks: [], errors: [ "You must be logged in" ] }
            end

            list = List.find_by(id: list_id)

            if list.nil?
                return { tasks: [], errors: [ "List not found" ] }
            end

            if list.board.user_id != user.id
                return { tasks: [], errors: [ "Not authorized" ] }
            end

            task_ids.each_with_index do |id, index|
                task = Task.find_by(id: id)
                task.update(position: index, list_id: list_id)
            end

            { tasks: list.tasks.order(:position), errors: [] }
        end
    end
end
