module Mutations
  class CreateBoard < BaseMutation
    argument :title, String, required: true

    field :board, Types::BoardType, null: true
    field :errors, [ String ], null: false

    def resolve(title:)
      user = context[:current_user]

      if user.nil?
        return { board: nil, errors: [ "You must be logged in" ] }
      end

      board = Board.new(title: title, user: user)

      if board.save
        { board: board, errors: [] }
      else
        { board: nil, errors: board.errors.full_messages }
      end
    end
  end
end
