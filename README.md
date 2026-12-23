# Plandalf for Middleman

Add a Buy button, an inline Checkout or a Deadline timer to articles and pages. Sellers need a [Plandalf account](https://plandalf.com). Free for your first $2k in sales.

Setup guide with screenshots: https://plandalf.com/docs/frameworks/middleman

Tested Middleman 4.6.3 on Ruby 3.4.8 with ERB templates. Ran ruby test.rb, built the gem, installed it twice, removed it and restored it. Checked four static pages over HTTP at each stage. Tested in Chrome at 1280 and 390 pixels. No test payment was made.

Add this to your Gemfile and run `bundle install`.

```ruby
gem "middleman-plandalf", github: "plandalf/middleman-plandalf", tag: "v1.0.0"
```

The gem file is also on the [releases page](https://github.com/plandalf/middleman-plandalf/releases). Remove duplicate SDK tags.

In config.rb add

```ruby
require "middleman-plandalf"
activate :plandalf, host: "admin.plandalf.dev", mode: "live", load_on_every_page: false
```

Run bundle exec middleman build.

Use these helpers in ERB templates.

```erb
<%= plandalf_buy_button "course", label: "Buy now", align: "center", css: "btn", timer: "spring", frame: "modal", size: "wide" %>

<%= plandalf_checkout "https://shop.plandalf.dev/o/course", mode: "test" %>

<%= plandalf_deadline_timer "spring", frame: "bar" %>
```
Run `ruby test.rb` from source with Minitest installed.

- Buy button opens a Checkout. Inline Checkout displays it in the page. Checkout link accepts a slug or the final path segment of a pasted HTTP or HTTPS link.
- Deadline timer shows the time remaining. Use the Timer slug after plandalf_deadline_timer or in the button's optional timer setting. Deadline timers need your shop's own host ending in .plandalf.dev. Enter the hostname alone.
- Button text (label) defaults to Buy now. CSS class (css) defaults to plandalf-button. Alignment (align) accepts left, center or right.
- Opens as (frame on a button) accepts modal (Centred box), slideout (Panel from the side), bottom (Sheet from the bottom) or fullscreen (Full screen).
- Checkout size (size) accepts standard, compact, wide or fullscreen.
- Shows as (frame on a timer) accepts inline (In the page), bar (Floating bar) or banner (Strip at the top of the page).
- Mode (mode) accepts live or test. Leave out for the site default. For Test, add your site's address in Plandalf under Settings > Advanced > Test domains and connect a Stripe test account; without both the checkout is live even when you choose Test.

The browser loads Plandalf's script at `https://<host>/js/plandalf-sdk.js` asynchronously once per HTML page with an element or on every HTML page if enabled. It can request Checkout and timer data from Plandalf. No API key or build-time Plandalf requests. See [content security policy](https://plandalf.com/docs/help/troubleshooting#csp).

MIT licence. Remove the elements and plugin configuration before uninstalling and rebuilding.

