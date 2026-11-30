class AddTuitionFeeToCourses < ActiveRecord::Migration[8.1]
  def change
    add_column :courses, :tuition_fee, :integer
  end
end
