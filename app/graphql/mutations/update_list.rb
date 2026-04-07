module Mutations
  class UpdateList < BaseMutation
    argument :id, ID, required: true
    argument :title, String, required: false

    field :list, Types::ListType, null: true
    field :errors, [ String ], null: false

    def resolve(id:, title: nil)
      user = context[:current_user]

      if user.nil?
        return { list: nil, errors: [ "You must be logged in" ] }
      end

      list = List.find_by(id: id)

      if list.nil?
        return { list: nil, errors: [ "List not found" ] }
      end

      if list.board.user_id != user.id
        return { list: nil, errors: [ "Not authorized" ] }
      end

      list.title = title if title

      if list.save
        { list: list, errors: [] }
      else
        { list: nil, errors: list.errors.full_messages }
      end
    end
  end
end
