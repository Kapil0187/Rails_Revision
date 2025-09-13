class AddReferenceToReview < ActiveRecord::Migration[8.0]
  def change
    add_reference :reviews, :book, foreign_key: true
    add_reference :reviews, :customer, foreign_key: true
  end
end
