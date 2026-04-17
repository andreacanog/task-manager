module Mutations
    class ReorderLists < BaseMutation
        argument :board_id, Integer, required: true
        argument :list_ids, [ Integer ], required: true

        field :lists, [ Types::ListType ], null: false
        field :errors, [ String ], null: false

        def resolve(board_id:, list_ids:)
            user = context[:current_user]

            if user.nil?
                return { lists: [], errors: [ "You must be logged in" ] }
            end

            board = Board.find_by(id: board_id)

            if board.nil?
                return { lists: [], errors: [ "Board not found" ] }
            end

            if board.user_id != user.id
                return { lists: [], errors: [ "Not authorized" ] }
            end

            list_ids.each_with_index do |id, index|
                list = List.find_by(id: id)
                list.update(position: index)
            end

            { lists: board.lists.order(:position), errors: [] }
        end
    end
end
