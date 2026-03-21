class Livro < ApplicationRecord
	validates :titulo, presence: true
	validates :autor, presence: true
	validates :descricao, presence: true
	validates :nota, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 0, less_than_or_equal_to: 10 }
end
