# Fallback secret key for development
# In production, use: rails credentials:edit
Rails.application.secret_key_base ||= ENV['SECRET_KEY_BASE'] || 'development_secret_key_change_in_production_12345678901234567890123456789012345678901234567890'


