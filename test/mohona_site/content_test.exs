defmodule MohonaSite.ContentTest do
  use ExUnit.Case

  test "all_posts returns list of posts" do
    posts = MohonaSite.Content.all_posts()
    assert is_list(posts)
  end

  test "get_by_slug! finds post by slug" do
    posts = MohonaSite.Content.all_posts()
    if length(posts) > 0 do
      post = List.first(posts)
      found = MohonaSite.Content.get_by_slug!(post.slug)
      assert found.slug == post.slug
    end
  end

  test "recent_posts returns limited posts" do
    recent = MohonaSite.Content.recent_posts(3)
    assert length(recent) <= 3
  end
end
