# frozen_string_literal: true

module Types
  class MutationType < Types::BaseObject
    field :sign_up, mutation: Mutations::SignUp
    field :sign_in, mutation: Mutations::SignIn
    field :create_board, mutation: Mutations::CreateBoard
    field :update_board, mutation: Mutations::UpdateBoard
    field :delete_board, mutation: Mutations::DeleteBoard
    field :create_list, mutation: Mutations::CreateList
    field :update_list, mutation: Mutations::UpdateList
    field :delete_list, mutation: Mutations::DeleteList
    field :create_task, mutation: Mutations::CreateTask
    field :update_task, mutation: Mutations::UpdateTask
    field :delete_task, mutation: Mutations::DeleteTask
    field :reorder_lists, mutation: Mutations::ReorderLists
    field :reorder_tasks, mutation: Mutations::ReorderTasks
  end
end
