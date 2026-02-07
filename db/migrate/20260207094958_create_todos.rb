# ファイル名の先頭数字はタイムスタンプで、実行順を決める規約
# CreateTodos はクラス名で、create_todos.rb と対応する
class CreateTodos < ActiveRecord::Migration[8.1]
  def change
    # create_table :todos でテーブル名を規約通りに作成
    create_table :todos do |t|
      t.string :title
      t.boolean :completed

      # t.timestamps は created_at / updated_at を自動で作る省略記法
      t.timestamps
    end
  end
end
