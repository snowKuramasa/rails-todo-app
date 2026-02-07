# Todo というクラス名は、規約で todos テーブルに対応する
# （単数形のモデル名 ⇔ 複数形のテーブル名）
#
# 継承している ApplicationRecord は、
# ActiveRecord::Base をアプリ共通の基底クラスにしたもの
# （Railsが自動生成する省略ルール）
#
# バリデーションや関連はここに書く
class Todo < ApplicationRecord
end
