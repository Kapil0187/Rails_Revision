class AddColumnsToBook < ActiveRecord::Migration[8.0]
  def change
    remove_column :books, :author, :string
    add_column :books, :year_published, :integer
    add_column :books, :isbn, :string
    add_column :books, :price, :decimal
    add_column :books, :out_of_print, :boolean
    add_column :books, :views, :integer
  end
end
