require "net/http"
require "uri"
require "json"

class NanoBananaApiService
    def initialize(prompt, image)
        @prompt = prompt
        @image = image
    end

    private

    def api_key
        ENV.fetch("NANO_BANANA_API_KEY")
    end

    def api_url
        "https://api.nanobananaapi.ai/api/v1/nanobanana/generate"
    end

    def headers
        {
            "Authorization" => "Bearer #{api_key}",
            "Content-Type" => "application/json"
        }
    end
    
    def body
        {
            "prompt" => @prompt,
            "imageUrls" => [@image]
            "type" => "IMAGETOIAMGE",
        }
    end
end



