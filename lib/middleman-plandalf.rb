# frozen_string_literal: true

require "middleman-core"
require_relative "plandalf"

module Plandalf
  class Loader
    def initialize(app, settings)
      @app = app
      @settings = settings
    end

    def call(env)
      status, headers, body = @app.call(env)
      return [status, headers, body] unless status == 200 && headers["content-type"].to_s.start_with?("text/html")

      begin
        html = +""
        body.each { |part| html << part }
        html = Plandalf.inject(html, *@settings)
        [status, headers.merge("content-length" => html.bytesize.to_s), [html]]
      ensure
        body.close if body.respond_to?(:close)
      end
    end
  end

  class Extension < Middleman::Extension
    option :host, "admin.plandalf.dev", "Plandalf host. Deadline timers need your shop's own host."
    option :mode, "live", "Mode"
    option :load_on_every_page, false, "Load on every page"

    def initialize(app, options_hash = {}, &block)
      super
      settings = [options.host, options.mode, options.load_on_every_page]
      Plandalf.validate(*settings)
      app.use Loader, settings
    end

    helpers do
      Plandalf::OPTIONS.each_key do |kind|
        define_method(kind) do |slug = nil, **args|
          mode = app.extensions[:plandalf].options.mode
          Plandalf.render(kind, slug, args, mode, current_resource.source_file).html_safe
        rescue RuntimeError => error
          warn error.message
          raise
        end
      end
    end
  end
end

Middleman::Extensions.register(:plandalf, Plandalf::Extension)
