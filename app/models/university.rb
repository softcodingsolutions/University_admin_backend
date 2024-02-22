class University < ApplicationRecord
  scope :accepted, -> { where(status: 'accepted') } 
  scope :pending, -> { where(status: 'pending') } 
  scope :rejected, -> { where(status: 'rejected') } 

  enum status: {
    pending: 0,
    rejected: 1,
    accepted: 2
  }
end
