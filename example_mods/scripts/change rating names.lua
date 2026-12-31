-- original comment & script by Snirozu
-- https://gamebanana.com/questions/37875

-- edited by kommit
-- https://gamebanana.com/members/2028555

-- to edit the ratings, just change the text inside the thing like this: setRatingNameAlt("your rating here")
-- you can also edit the ratingPercents if you want to add more accuracy stuff to be more specific or something

function onUpdateScore(missed)
    ratingPercent = getProperty("ratingPercent")

    if getProperty("ratingName") ~= "?" then

        -- SFC 100% accuracy
        if ratingPercent == 1 then
            setRatingNameAlt("Alright This is Happening!")

        -- 90% accuracy
        elseif ratingPercent > 0.9 then
            setRatingNameAlt("Doing Good!")

        -- 80% accuracy
        elseif ratingPercent > 0.8 then
            setRatingNameAlt("Great!")

        -- 70% accuracy
        elseif ratingPercent > 0.7 then
            setRatingNameAlt("Its uh Alright")

        -- 69% accuracy
        elseif ratingPercent > 0.69 then
            setRatingNameAlt("NOICE!")
        -- 68% accuracy
        elseif ratingPercent > 0.68 then
            setRatingNameAlt("Good I guess?")

        -- 67% accuracy
        elseif ratingPercent > 0.67 then
            setRatingNameAlt("Dont SAY IT")

        -- 60% accuracy
        elseif ratingPercent > 0.6 then
            setRatingNameAlt("Good I guess?")

        -- 50% accuracy
        elseif ratingPercent > 0.5 then
            setRatingNameAlt("Enough Games")

        -- 40% accuracy
        elseif ratingPercent > 0.4 then
            setRatingNameAlt("Your soul will be mine")

        -- 30% accuracy
        elseif ratingPercent > 0.3 then
            setRatingNameAlt("You will become my puppet")

        -- 20% accuracy
        elseif ratingPercent > 0.2 then
            setRatingNameAlt("I SAID YOU WILL BECOME MY PUPPET")

        -- 10% accuracy
        elseif ratingPercent > 0.1 then
            setRatingNameAlt("Uh are you even there?")

        -- 0% accuracy
        elseif ratingPercent == 0.0 then
            setRatingNameAlt("X!!!!!!!!!!!! I THINK THE PLAYER IS DEAD")
        end
    else
        setRatingNameAlt(nil)
    end
end

-- Função para arredondar números com precisão
function round(num, numDecimalPlaces)
    local mult = 10^(numDecimalPlaces or 0)
    return math.floor(num * mult + 0.5) / mult
end

function setRatingNameAlt(newRating)
    score = getProperty("songScore")
    songMisses = getProperty("songMisses")
    ratingPercent = getProperty("ratingPercent")
    ratingFC = getProperty("ratingFC")

    ratingDetails = ""

    if getProperty("ratingName") ~= "?" then
        -- Arredondando a porcentagem para 2 casas decimais
        local roundedPercentage = round(ratingPercent * 100, 2)
        ratingDetails = " (" .. roundedPercentage .. "%) - " .. ratingFC
    end

    setProperty("scoreTxt.text", "Score: " .. score .. " | Misses: " .. songMisses .. " | Rating: " .. newRating .. ratingDetails)
end





-- script modified by jomihep i think lol