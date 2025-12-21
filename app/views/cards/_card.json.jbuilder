json.extract! card, :id, :board_id, :content, :visible, :order, :created_at, :updated_at
json.url card_url(card, format: :json)
