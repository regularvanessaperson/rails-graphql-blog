class User < ApplicationRecord
    has_many :posts, dependent: :destroy
    has_many :comments, dependent: :destroy

    def full_name
        "#{first_name} #{last_name}"
    end

    def address
        "#{number} #{street} , #{city}, #{postcode}, #{country}"
    end
end
