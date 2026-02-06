# September 25, 2025        

class AuthenticationError < Exception; end

# A mock search engine
# that returns a random number instead of an actual count.
class SearchEngine
  def self.count(query, api_key)
    unless valid?(api_key)
      raise AuthenticationError, 'API key is not valid.'
    end

    rand(200_000)
  end

  private

  def self.valid?(key)
    key == 'LS1A'
  end
end

module DoesItRock
  API_KEY = 'LS1A'

  class NoScore; end

  class Score
    def self.for_term(term)
      positive = SearchEngine.count(%{"#{term} rocks"}, API_KEY)
      negative = SearchEngine.count(%{"#{term} is not fun"}, API_KEY)

      (positive * 100) / (positive + negative)
    rescue Exception
      NoScore
    end
  end

  def self.find_out(term)
    score = Score.for_term(term)

    case score
    when NoScore
      "No idea about #{term}..."
    when 0...40
      "#{term} is not fun."
    when 40...60
      "#{term} seems to be ok..."
    else
      "#{term} rocks!"
    end
  rescue Exception => e
    e.message
  end
end

# Example (your output may differ)

puts DoesItRock.find_out('Sushi') # Sushi seems to be ok...
puts DoesItRock.find_out('Rain')  # Rain is not fun.
puts DoesItRock.find_out('Bug hunting') # Bug hunting rocks!

# The unintended behavior of our code is caused by two independent issues:

# The AuthenticationError is raised, but the Score::for_term method catches it, so it never reaches the DoesItRock::find_out method. If the API key is wrong, we want the AuthenticationError to reach the find_out method. One way to achieve this is to simply remove the rescue clause in Score::for_term. But this would also prevent us from rescuing other exceptions, like a possible ZeroDivisionError, which arguably is a perfect occasion to return no score. In order to solve this, we decide to rescue only that specific exception within Score::for_term and let all others through.

# When the return value of Score::for_term is NoScore, the case statement in DoesItRock::find_out does not behave as expected. In order to fix this, Score::for_term has to return an instance of the NoScore class (i.e. NoScore.new), instead of the name of the class itself.

# In addition, we inherit from and rescue Exceptions. This does not influence the behavior of our code directly, but it is highly discouraged. Instead, we should inherit from StandardError.