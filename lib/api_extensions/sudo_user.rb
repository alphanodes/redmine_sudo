# frozen_string_literal: true

module ApiExtensions
  # Whether a user may become administrator, in the user and in the user list,
  # shown to administrators (a sudoer is one in every API request) and the user
  class SudoUser < Base
    node 'users/show', 'user', record: :@user
    node 'users/index', 'users/user', records: :@users

    def visible?(user)
      User.current.admin? || User.current == user
    end

    def add(api, user)
      api.sudoer user.sudoer?
    end
  end
end
