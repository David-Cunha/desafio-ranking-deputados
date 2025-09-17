class Deputy < ApplicationRecord
  has_many :expenses, dependent: :destroy
end