class MessagesController < ApplicationController
    before_action :set_message, only: [:show, :toggle_read]
  
    def index
      @messages = Message.order(created_at: :desc).limit(10)
    end
  
    def show
      respond_to do |format|
        format.turbo_stream
        format.html
      end
    end
  
    def toggle_read
      @message.update(read: !@message.read)
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to messages_path }
      end
    end
  
    private
  
    def set_message
      @message = Message.find(params[:id])
    end
  end
  
  
  
  
  
  
  
  
  
  