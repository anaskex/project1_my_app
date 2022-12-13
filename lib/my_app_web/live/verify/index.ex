defmodule MyAppWeb.Verify.Index do
  alias MyApp.Chat
  use MyAppWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, email_exist: false, password_exist: false, email: "", password: "")}
  end

  def handle_event("verify-email", params, socket) do
    case Map.fetch!(params, "value") |> Chat.search_email() do
      true -> {:noreply, assign(socket, email_exist: true, email: Map.fetch!(params, "value"))}
      false -> {:noreply, assign(socket, email_exist: false, password_exist: false)}
    end
  end

  def handle_event("verify-password", params, socket) do
    with true <- socket.assigns.email_exist,
         password <- Map.fetch!(params, "value") do
      case Chat.verify_user(%{email: socket.assigns.email, password: password}) do
        true -> {:noreply, assign(socket, password_exist: true)}
        false -> {:noreply, assign(socket, password_exist: false)}
      end
    else
      false -> {:noreply, assign(socket, password_exist: false)}
    end
  end
end
