class User < ApplicationRecord
  pay_customer stripe_attributes: :stripe_attributes, default_payment_processor: :stripe
  after_create_commit -> { self.set_payment_processor :stripe }

  def stripe_attributes(pay_customer)
    {
      address: {
        city: pay_customer.owner.city,
        country: pay_customer.owner.country
      },
      metadata: {
        pay_customer_id: pay_customer.id,
        user_id: id # or pay_customer.owner_id
      }
    }
  end

  def pay_should_sync_customer?
    # super will invoke Pay's default (e-mail changed)
    super || self.saved_change_to_city? || self.saved_change_to_country? || self.saved_change_to_name?
  end
end
