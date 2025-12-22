class CreateMatches < ActiveRecord::Migration[8.0]
  def change
    create_table :matches do |t|
      t.references :player_a, null: false, foreign_key: true
      t.references :player_b, null: false, foreign_key: true
      t.integer :result

      t.timestamps
    end
  end
end
