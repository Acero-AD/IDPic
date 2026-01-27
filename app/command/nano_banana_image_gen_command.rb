class NanoBananaImageGenCommand
    def initialize(image)
        @image = image
    end

    def call
        puts "Generating image for #{@image}"
    end


    private

    def prompt
        <<~PROMPT
        You are a helpful assistant that generates images.
        You are editing an image to make it look like an ID photo.
        Kepp the phase human in it as it is, except if he/she is smilling, then change it to a neutral face.
        Keep the image as close to the original as possible.
        I want to edit the image #{@image} to remove the background for a white studio background.
        PROMPT
    end
end