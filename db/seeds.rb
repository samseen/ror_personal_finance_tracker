# Create demo user
user = User.find_or_create_by(email: 'demo@example.com') do |u|
  u.password = 'password123'
  u.name = 'Demo User'
end

# Create sample categories
categories = [
  { name: 'Food & Dining', color: '#3B82F6' },
  { name: 'Transportation', color: '#10B981' },
  { name: 'Shopping', color: '#F59E0B' },
  { name: 'Bills & Utilities', color: '#EF4444' },
  { name: 'Entertainment', color: '#8B5CF6' },
  { name: 'Salary', color: '#06B6D4' },
  { name: 'Freelance', color: '#14B8A6' }
].map do |cat_data|
  user.categories.find_or_create_by(name: cat_data[:name]) do |c|
    c.color = cat_data[:color]
  end
end

# Create sample transactions
if user.transactions.count == 0
  income_categories = categories.select { |c| ['Salary', 'Freelance'].include?(c.name) }
  expense_categories = categories.reject { |c| ['Salary', 'Freelance'].include?(c.name) }
  
  # Add income transactions
  3.times do |i|
    user.transactions.create!(
      amount: [2000, 1500, 3000].sample,
      transaction_type: 'income',
      description: income_categories.sample.name,
      date: (30 - i).days.ago,
      category: income_categories.sample
    )
  end
  
  # Add expense transactions
  20.times do |i|
    user.transactions.create!(
      amount: rand(10..500),
      transaction_type: 'expense',
      description: ['Grocery shopping', 'Gas', 'Movie tickets', 'Restaurant', 'Coffee', 'Uber ride'].sample,
      date: rand(30).days.ago,
      category: expense_categories.sample
    )
  end
end

puts "Seeded database with demo user (email: demo@example.com, password: password123)"


