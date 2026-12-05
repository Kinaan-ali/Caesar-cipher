#ruby ceaser-cipher/ceaserCipher.rb

def caesarCipher(text, shift_num)
  shifted_text_array = []

  seperated_text = text.split("")
  seperated_text.map do |item|
    ascii_num = item.ord
    if ascii_num.between?(65, 90) || ascii_num.between?(97, 122)
      
      
      # ascii_num = ascii_num + shift_num
      for i in 0...shift_num
        ascii_num += 1
        if ascii_num > 90 && ascii_num < 97
          ascii_num = 65
        elsif ascii_num > 122
          ascii_num = 97
        end
      end
      
      shifted_text_array.push(ascii_num.chr)
    else
      shifted_text_array.push(item)
    end

  end
  p shifted_text_array.join

end
