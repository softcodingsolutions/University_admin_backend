class AddAwsUrlToUniversity < ActiveRecord::Migration[7.0]
  def change
    add_column :universities, :aws_url, :string
  end
end
