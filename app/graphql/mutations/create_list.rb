module Mutations
  class CreateList < BaseMutation
    argument :title, String, required: true
    argument :board_id, ID, required: true

    field :list, Types::ListType, null: true
    field :errors, [ String ], null: false

    def resolve(title:, board_id:)
      user = context[:current_user]

      if user.nil?
        return { list: nil, errors: [ "You must be logged in" ] }
      end

      board = Board.find_by(id: board_id)

      if board.nil?
        return { list: nil, errors: [ "Board not found" ] }
      end

      if board.user_id != user.id
        return { list: nil, errors: [ "Not authorized" ] }
      end

      position = board.lists.count + 1
      list = List.new(title: title, board: board, position: position)

      if list.save
        { list: list, errors: [] }
      else
        { list: nil, errors: list.errors.full_messages }
      end
    end
  end
end
