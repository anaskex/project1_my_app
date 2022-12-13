defmodule MyApp.Repo.Migrations.CreateProfileTable do
  use Ecto.Migration

  def change do
    create table(:profile) do
      add(:email, :string)
      add(:password, :string)

      timestamps()
    end
  end
end
