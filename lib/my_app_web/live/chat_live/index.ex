# lib/liveview_chat_web/live/chat_live/index.ex
defmodule MyAppWeb.ChatLive.Index do
  use MyAppWeb, :live_view

  alias MyApp.Chat

  def mount(_params, _session, socket) do
    if connected?(socket) do
      MyAppWeb.Endpoint.subscribe(topic)
    end

    messages = Chat.list_messages()

    {:ok, assign(socket, username: username, messages: messages, title_style: title_style(""))}
  end

  def handle_info(%{event: "message", payload: message}, socket) do
    {:noreply, assign(socket, messages: socket.assigns.messages ++ [message])}
  end

  def handle_event("send", %{"text" => text}, socket) do
    MyAppWeb.Endpoint.broadcast(topic, "message", %{
      message: text,
      username: socket.assigns.username
    })

    Chat.create_message(%{username: socket.assigns.username, message: text})

    {:noreply, socket}
  end

  def handle_event("title-click", %{}, socket) do
    "color: " <> color = socket.assigns.title_style
    {:noreply, assign(socket, title_style: title_style(color))}
  end

  defp username, do: "User #{Enum.random(1..100)}"

  defp topic, do: "chat"

  defp title_style(value),
    do: "color: " <> Enum.random(["red", "green", "blue", "black", "yellow", "pink"] -- [value])
end
