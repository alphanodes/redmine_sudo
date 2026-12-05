# frozen_string_literal: true

module ApiExtensions
  # Whether a user may become administrator, shown to administrators and the user
  class SudoUser < Base
    node 'users/show', 'user', record: :@user

    def visible?(user)
      User.current.admin? || User.current == user
    end

    def add(api, user)
      api.sudoer user.sudoer?
    end
  end
end
