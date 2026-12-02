# frozen_string_literal: true

require File.expand_path '../../test_helper', __FILE__

class UserQueryTest < RedmineSudo::TestCase
  def setup
    User.current = users :users_001
  end

  # Another plugin may build the columns itself and already offer the column
  # under the name of the admin field
  def test_admin_column_is_offered_once_under_the_name_of_the_admin_field
    names = UserQuery.new(name: '_').available_columns.map(&:name)

    assert_equal [User.admin_column_field.to_sym], names.grep(/\A(admin|#{User.admin_column_field})\z/)
  end
end
