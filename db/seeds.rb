# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
Tag.create([
  { name: 'スキルアップ', state: 'goal'  },
  { name: '戦術', state: 'goal' },
  { name: 'フィジカル', state: 'goal' },
  { name: 'メンタル', state: 'goal' },
  { name: 'チームワーク' , state: 'goal'},
  { name: '練習' , state: 'goal'},
  { name: '試合' , state: 'goal'},
  { name: '未着手' , state: 'status'},
  { name: '取り組み中' , state: 'status'},
  { name: '完了', state: 'status' }
])