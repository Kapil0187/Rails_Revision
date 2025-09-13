class Book < ApplicationRecord
    belongs_to :author
    belongs_to :supplier
    has_many :reviews
    has_and_belongs_to_many :order, join_table: "books_orders"
    self.primary_key = [:author_id, :id]

    scope :in_print, -> { where(out_of_print: false) }
    scope :out_of_print, -> { where(out_of_print: true) }
    scope :old, -> { where(year_published: ...50.year.ago.year) }
    scope :out_of_print_and_expensive, -> { out_of_print.where("price > ?", 500)}
    scope :costs_more_than, ->(amount) { where("price > ?", amount) }
end
