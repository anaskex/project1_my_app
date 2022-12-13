defmodule MyApp.Repo.Migrations.CreateMessageTable do
  use Ecto.Migration

  def change do
    create table(:message) do
      add(:username, :string)
      add(:message, :string)

      timestamps()
    end
  end
end
