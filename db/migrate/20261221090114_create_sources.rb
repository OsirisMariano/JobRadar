class CreateSources < ActiveRecord::Migration[8.1]
  def change
    create_table :sources do |t|
      t.string :name
      t.string :website
      t.boolean :active, default: true, null: false

      t.timestamps
    end
  end
end
