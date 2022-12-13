defmodule MyApp.Chat.Profile do
  use Ecto.Schema
  import Ecto.Changeset

  schema "profile" do
    field :email, :string
    field :password, :string

    timestamps()
  end

  @doc false
  def changeset(product, attrs) do
    product
    |> cast(attrs, [:email, :password])
    |> validate_required([:email, :password])
  end
end
