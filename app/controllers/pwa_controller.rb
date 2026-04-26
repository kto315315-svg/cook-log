class PwaController < ActionController::Base
  def manifest
    render "pwa/manifest", formats: :json, content_type: "application/manifest+json"
  end
end
