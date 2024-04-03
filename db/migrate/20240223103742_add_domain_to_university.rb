class AddDomainToUniversity < ActiveRecord::Migration[7.0]
  def change
    add_column :universities, :domain, :string
  end
end
