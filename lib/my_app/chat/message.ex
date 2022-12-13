defmodule MyApp.Chat.Message do
  use Ecto.Schema
  import Ecto.Changeset

  schema "message" do
    field :username, :string
    field :message, :string

    timestamps()
  end

  @doc false
  def changeset(product, attrs) do
    product
    |> cast(attrs, [:username, :message])
    |> validate_required([:username, :message])
  end
end
