module Mutations
  class DeleteList < BaseMutation
    argument :id, ID, required: true

    field :success, Boolean, null: false
    field :errors, [ String ], null: false

    def resolve(id:)
      user = context[:current_user]

        if user.nil?
            return { success: false, errors: [ "You must be logged in" ] }
        end

        list = List.find_by(id: id)

        if list.nil?
            return { success: false, errors: [ "List not found" ] }
        end

        if list.board.user_id != user.id
            return { success: false, errors: [ "Not authorized" ] }
        end

        list.destroy
        { success: true, errors: [] }
    end
  end
end
