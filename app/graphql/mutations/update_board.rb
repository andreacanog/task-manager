module Mutations
  class UpdateBoard < BaseMutation
    argument :id, ID, required: true
    argument :title, String, required: false

    field :board, Types::BoardType, null: true
    field :errors, [ String ], null: false

    def resolve(id:, title: nil)
      user = context[:current_user]

      if user.nil?
        return { board: nil, errors: [ "You must be logged in" ] }
      end

      board = Board.find_by(id: id)

      if board.nil?
        return { board: nil, errors: [ "Board not found" ] }
      end

      if board.user_id != user.id
        return { board: nil, errors: [ "Not authorized" ] }
      end

      board.title = title if title

      if board.save
        { board: board, errors: [] }
      else
        { board: nil, errors: board.errors.full_messages }
      end
    end
  end
end
