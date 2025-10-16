local startingToken = 'My mental health issues:'

local chars = 'QWERTYUIOPASDFGHJKLZXCVBNM,./\\1234567890-=_+!@#$%^&*(){}[]qwertyuiopasdfghjklzxcvbnm~`| '
local simplifiedChars = 'QWERTYUIOPASDFGHJKLZXCVBNMqwertyuiopasdfghjklzxcvbnm '
local wordList = {
  "Major depressive disorder",
  "Persistent depressive disorder (dysthymia)",
  "Bipolar I disorder",
  "Bipolar II disorder",
  "Cyclothymic disorder",
  "Generalized anxiety disorder",
  "Panic disorder",
  "Agoraphobia",
  "Specific phobia",
  "Social anxiety disorder (social phobia)",
  "Obsessive–compulsive disorder (OCD)",
  "Post-traumatic stress disorder (PTSD)",
  "Acute stress disorder",
  "Adjustment disorder",
  "Separation anxiety disorder",
  "Selective mutism",
  "Panic attack (recurrent as a clinical feature)",
  "Illness anxiety disorder (hypochondriasis)",
  "Somatic symptom disorder",
  "Conversion disorder (functional neurological symptom disorder)",
  "Body dysmorphic disorder",
  "Hoarding disorder",
  "Trichotillomania (hair-pulling disorder)",
  "Excoriation (skin-picking) disorder",
  "Anorexia nervosa",
  "Bulimia nervosa",
  "Binge-eating disorder",
  "Other specified feeding or eating disorder (OSFED)",
  "Insomnia disorder",
  "Hypersomnolence disorder",
  "Narcolepsy",
  "Restless legs syndrome",
  "Oppositional defiant disorder (ODD)",
  "Conduct disorder",
  "Intermittent explosive disorder",
  "Antisocial personality disorder",
  "Borderline personality disorder",
  "Narcissistic personality disorder",
  "Histrionic personality disorder",
  "Avoidant personality disorder",
  "Dependent personality disorder",
  "Schizoid personality disorder",
  "Schizotypal personality disorder",
  "Paranoid personality disorder",
  "Schizophrenia",
  "Schizoaffective disorder",
  "Brief psychotic disorder",
  "Delusional disorder",
  "Psychotic disorder due to another medical condition",
  "Substance use disorder",
  "Substance-induced mood disorder",
  "Substance-induced psychotic disorder",
  "Alcohol withdrawal delirium (delirium tremens)",
  "Neurocognitive disorder due to Alzheimer’s disease",
  "Vascular neurocognitive disorder",
  "Frontotemporal neurocognitive disorder",
  "Lewy body dementia",
  "Traumatic brain injury–related neurocognitive disorder",
  "Delirium",
  "Autism spectrum disorder",
  "Attention-deficit/hyperactivity disorder (ADHD)",
  "Tic disorders (including Tourette’s disorder)",
  "Gender dysphoria",
  "Reactive attachment disorder (RAD)",
  "Disinhibited social engagement disorder (DSED)",
  "Childhood-onset fluency disorder (stuttering)",
  "Persistent complex bereavement disorder",
  "Prolonged grief disorder",
  "Internet gaming disorder",
  "Gambling disorder",
  "Sexual dysfunctions (psychological components)",
  "Paraphilic disorders",
  "Developmental coordination disorder",
  "Language disorder (childhood onset)",
  "Specific learning disorder",
  "Medication-induced movement disorders",
  "Catatonia",
  "Factitious disorder imposed on self",
  "Factitious disorder imposed on another",
  "Malingering",
  "Sleep-related breathing disorders with psychiatric effects",
  "Chronic pain disorder with psychological factors",
  "Postpartum depression",
  "Postpartum psychosis",
  "Perinatal anxiety disorders",
  "Speech-sound disorder (childhood)",
  "Other specified mental disorder",
  "Dissociative identity disorder"
}

local map = {}
local rev = {}
for i = 1, #chars do
    local ch = chars:sub(i,i)
    local word = wordList[i] or error("wordList missing entry for char index "..i)
    map[ch] = word
    rev[word] = ch
end

local function encode(str)
     local encoded = startingToken
    local converted = 0

    for i=1, #str do
        local char = str:sub(i, i)

        if map[char] then
           
            encoded = encoded .. (converted > 0 and ', ' or ' ') .. map[char] 
            converted = converted + 1
        end
    end


    return encoded
end

local function decode(encoded)
    if encoded:sub(1, #startingToken) ~= startingToken then
        error("Invalid encoding: missing starting token")
    end
    local rest = encoded:sub(#startingToken + 1):gsub("^%s*", "")

    if rest == "" then return "" end

    local decoded = {}
    local sep = ", "
    local i = 1
    while i <= #rest do
        local j = rest:find(sep, i, true)
        if not j then
            local word = rest:sub(i)
            local ch = rev[word] or error("Unknown token word: "..tostring(word))
            decoded[#decoded+1] = ch
            break
        else
            local word = rest:sub(i, j-1)
            local ch = rev[word] or error("Unknown token word: "..tostring(word))
            decoded[#decoded+1] = ch
            i = j + #sep
        end
    end

    return table.concat(decoded)
end
--[[
local encoded = encode('I love Yonkagor!')
print(encoded)
]]


local decoded = decode('My mental health issues: Agoraphobia, Dissociative identity disorder, Catatonia, Persistent complex bereavement disorder, Sleep-related breathing disorders with psychiatric effects, Attention-deficit/hyperactivity disorder (ADHD), Dissociative identity disorder, Generalized anxiety disorder, Persistent complex bereavement disorder, Postpartum depression, Medication-induced movement disorders, Internet gaming disorder, Developmental coordination disorder, Persistent complex bereavement disorder, Tic disorders (including Tourette’s disorder), Schizophrenia')
print(decoded)

