module Mutations
  class DeleteBoard < BaseMutation
    argument :id, ID, required: true

    field :success, Boolean, null: false
    field :errors, [ String ], null: false

    def resolve(id:)
      user = context[:current_user]

        if user.nil?
            return { success: false, errors: [ "You must be logged in" ] }
        end

        board = Board.find_by(id: id)

        if board.nil?
            return { success: false, errors: [ "Board not found" ] }
        end

        if board.user_id != user.id
            return { success: false, errors: [ "Not authorized" ] }
        end

        board.destroy
        { success: true, errors: [] }
    end
  end
end
