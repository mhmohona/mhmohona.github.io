defmodule MohonaSiteWeb.SitemapControllerTest do
  use MohonaSiteWeb.ConnCase

  test "GET /sitemap.xml", %{conn: conn} do
    conn = get(conn, ~p"/sitemap.xml")
    assert response(conn, 200) =~ "<?xml"
    assert response(conn, 200) =~ "<urlset"
  end
end
