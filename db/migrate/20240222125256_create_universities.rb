class CreateUniversities < ActiveRecord::Migration[7.0]
  def change
    create_table :universities do |t|
      t.string :name
      t.string :abbreviation
      t.date :founded_at
      t.string :website
      t.string :country
      t.string :state
      t.string :city
      t.string :email
      t.string :phone
      t.string :admin_email
      t.string :description

      t.timestamps
    end
  end
end
