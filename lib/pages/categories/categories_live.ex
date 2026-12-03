defmodule Bonfire.UI.Topics.CategoriesLive do
  use Bonfire.UI.Common.Web, :surface_live_view

  declare_extension(l("Topics"),
    icon: "mdi:bookshelf",
    emoji: "📚",
    description: l("Organise content and discussions according to topics."),
    default_nav: [
      Bonfire.UI.Topics.CategoriesLive,
      Bonfire.UI.Groups.SidebarGroupsLive
      # Bonfire.Classify.Web.LocalCategoriesLive
      # Bonfire.Classify.Web.RemoteCategoriesLive
    ]
  )

  declare_nav_link(l("Explore Topics"), icon: "heroicons-solid:newspaper")

  on_mount {LivePlugs, [Bonfire.UI.Me.LivePlugs.LoadCurrentUser]}

  def mount(_params, _session, socket) do
    {:ok,
     assign(
       socket,
       page: "topics",
       page_title: l("Topics"),
       categories: [],
       feed: nil,
       #  without_sidebar: true,
       page_info: nil,
       smart_input: nil,
       search_placeholder: nil,
       selected_tab: nil,
       sidebar_widgets: [
         users: [
           secondary: [{Bonfire.Tag.Web.WidgetTagsLive, []}]
         ],
         guests: [
           secondary: nil
         ]
       ]
     )}
  end

  def handle_params(params, uri, socket),
    do:
      Bonfire.Classify.LiveHandler.handle_params(
        params,
        uri,
        socket
      )
end
