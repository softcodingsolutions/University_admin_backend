class AddSubdomainToUniversity < ActiveRecord::Migration[7.0]
  def change
    add_column :universities, :subdomain, :string
  end
end
