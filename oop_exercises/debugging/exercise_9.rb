# September 25, 2025        You've Got Mail!

# Can you decipher and fix the error that the following code produces?

class Mail
  def to_s
    "#{self.class}" # Returns the class of the calling object, used with puts and string interpolation
  end
end

class Email < Mail
  attr_accessor :subject, :body # Getter and setter

  def initialize(subject, body)
    @subject = subject
    @body = body
  end
end

class Postcard < Mail
  attr_reader :text # Getter only

  def initialize(text)
    @text = text
  end
end

module Mailing
  def receive(mail, sender)
    mailbox << mail unless reject?(sender)
  end

  # Change if there are sources you want to block.
  def reject?(sender)
    false
  end

  def send_mail(destination, mail) # we change the name of this method to avoid accidental method overriding
    "Sending #{mail} from #{name} to: #{destination}"
    # Omitting the actual sending.
  end
end

class CommunicationsProvider
  attr_reader :name, :account_number

  include Mailing # must mix in module here

  def initialize(name, account_number=nil)
    @name = name
    @account_number = account_number
  end
end

class EmailService < CommunicationsProvider
  #include Mailing # can get rid of the mix in module here since we include it in the parent class

  attr_accessor :email_address, :mailbox

  def initialize(name, account_number, email_address)
    super(name, account_number)
    @email_address = email_address
    @mailbox = []
  end

  def empty_inbox
    self.mailbox = []
  end
end

class TelephoneService < CommunicationsProvider
  def initialize(name, account_number, phone_number)
    super(name, account_number)
    @phone_number = phone_number
  end
end

class PostalService < CommunicationsProvider
  attr_accessor :street_address, :mailbox

  def initialize(name, street_address)
    super(name)
    @street_address = street_address
    @mailbox = []
  end

  def change_address(new_address)
    self.street_address = new_address
  end
end

rafaels_email_account = EmailService.new('Rafael', 111, 'Rafael@example.com')
johns_phone_service   = TelephoneService.new('John', 122, '555-232-1121')
johns_postal_service  = PostalService.new('John', '47 Sunshine Ave.')
ellens_postal_service = PostalService.new('Ellen', '860 Blackbird Ln.')

puts johns_postal_service.send_mail(ellens_postal_service.street_address, Postcard.new('Greetings from Silicon Valley!'))
# => undefined method `860 Blackbird Ln.' for #<PostalService:0x00005571b4aaebe8> (NoMethodError)

# This is a case of accidental method overriding. We intended to call Mailing#send, but since we forgot to include the Mailing module in PostalService, this does not happen. First, Ruby looks for send on the method lookup path, and it actually finds a method with this name in the Object class. So it calls Object#send, which expects a method name as the first argument. Since the first argument we provide, '860 Blackbird Ln.', is not the name of any method, we get an error. In order to avoid overriding Object#send, we should rename our Mailing#send method to something unique, as seen in the solution above. We must also include the Mailing module into our parent class, CommunicationsProvider. This way, all subclasses of CommunicationsProvider will also have access to the methods in the Mailing module.