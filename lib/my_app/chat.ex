defmodule MyApp.Chat do
  @moduledoc """
  The Chat context.
  """

  import Ecto.Query, warn: false
  alias MyApp.Repo

  alias MyApp.Chat.Message

  @doc """
  Returns the list of messages.

  ## Examples

      iex> list_messages()
      [%Message{}, ...]

  """
  def list_messages do
    Repo.all(Message)
  end

  @doc """
  Creates a message.

  ## Examples

      iex> create_message(%{field: value})
      {:ok, %Message{}}

      iex> create_message(%{field: bad_value})
      {:error, %Ecto.Changeset{}}

  """
  def create_message(attrs \\ %{}) do
    %Message{}
    |> Message.changeset(attrs)
    |> Repo.insert()
  end

  alias MyApp.Chat.Profile

  def add_user!(attrs \\ %{}) do
    %Profile{}
    |> Profile.changeset(attrs)
    |> Repo.insert!()
  end

  def search_email(text) do
    Profile
    |> where([p], p.email == ^text)
    |> Repo.exists?()
  end

  def verify_user(attrs) do
    pwd =
      Profile
      |> where([p], p.email == ^attrs.email)
      |> select([p], p.password)
      |> Repo.one!()

    Bcrypt.verify_pass(attrs.password, pwd)
  end
end
