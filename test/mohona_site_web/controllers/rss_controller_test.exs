defmodule MohonaSiteWeb.RssControllerTest do
  use MohonaSiteWeb.ConnCase

  test "GET /rss.xml", %{conn: conn} do
    conn = get(conn, ~p"/rss.xml")
    assert response(conn, 200) =~ "<?xml"
    assert response(conn, 200) =~ "<rss"
  end
end
