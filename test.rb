# frozen_string_literal: true

require "minitest/autorun"
require_relative "lib/plandalf"

class PlandalfTest < Minitest::Test
  def button(slug, **args)
    Plandalf.render("plandalf_buy_button", slug, args, "live", "index.md")
  end

  def test_invalid
    ["evil.org", "a..plandalf.dev", "x.plandalf.dev:80"].each do |host|
      assert_raises(RuntimeError) { Plandalf.validate(host, "live", false) }
    end
    [nil, "../course", "https://a/", "<x>"].each do |slug|
      assert_raises(RuntimeError) { button(slug) }
    end
    assert_raises(RuntimeError) { button("a", timer: "<x>") }
  end

  def test_button
    html = button("https://x.com/o/course/?x=2", css: 'a" onclick="x', label: "<script>")
    assert_includes html, 'present="course"'
    assert_includes html, "&lt;script&gt;"
    refute_includes html, 'onclick="'
  end
end

class PageTest < Minitest::Test
  def inject(text, every = false)
    Plandalf.inject(text, 'admin.plandalf.dev', 'live', every)
  end

  def test_pages
    comment = '<!-- [plandalf_checkout course] -->'
    assert_equal comment, inject(comment)
    assert_includes inject(comment, true), 'script async'
    html = Plandalf.render('plandalf_checkout', 'abc', {}, 'test', 'a')
    assert_equal 1, inject(inject(html * 2)).scan('sdk.js').size
    assert_includes html, 'mode="test"'
    assert_match(/frame="bar"><\/div>/, Plandalf.render('plandalf_deadline_timer', 'abc', {frame: 'bar'}, 'live', 'a'))
    [nil, 'https://bad!/abc', '<bad>', 'https://a/'].each do |value|
      assert_match(/demo.erb/, assert_raises(RuntimeError) { Plandalf.render('plandalf_checkout', value, {}, 'live', 'demo.erb') }.message)
    end
    %i[mode frame size align timer].each do |key|
      assert_raises(RuntimeError) { Plandalf.render('plandalf_buy_button', 'ok', {key => '"'}, 'live', 'a') }
    end
  end
end
