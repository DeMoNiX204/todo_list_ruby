class Task < ApplicationRecord
    validates :title, presence: true
    validates :due_date, presence: true

    after_initialize :set_default_completed, if: :new_record?
    
    def set_default_completed
        self.completed ||= false
    end
    private
end
