# frozen_string_literal: true

module Types
  class QueryType < Types::BaseObject
    field :node, Types::NodeType, null: true, description: "Fetches an object given its ID." do
      argument :id, ID, required: true, description: "ID of the object."
    end

    def node(id:)
      context.schema.object_from_id(id, context)
    end

    field :nodes, [ Types::NodeType, null: true ], null: true, description: "Fetches a list of objects given a list of IDs." do
      argument :ids, [ ID ], required: true, description: "IDs of the objects."
    end

    def nodes(ids:)
      ids.map { |id| context.schema.object_from_id(id, context) }
    end

    # Boards
    field :boards, [ Types::BoardType ], null: false
    def boards
      context[:current_user].boards  
    end

    field :board, Types::BoardType, null: true do
      argument :id, ID, required: true
    end
    def board(id:)
      context[:current_user].boards.find(id)  
    end

    # Lists
    field :lists, [ Types::ListType ], null: false do
      argument :board_id, ID, required: true
    end
    def lists(board_id:)
      board = context[:current_user].boards.find(board_id)  
      board.lists
    end

    # Tasks
    field :tasks, [ Types::TaskType ], null: false do
      argument :list_id, ID, required: true
    end
    def tasks(list_id:)
      Task.where(list_id: list_id)
    end

    # Current logged in user
    field :me, Types::UserType, null: true
    def me
      context[:current_user]
    end
  end
end
