# Script for populating the database. You can run it as:
#
#     mix run priv/repo/seeds.exs
#
# Inside the script, you can read and write to any of your
# repositories directly:
#
#     MyApp.Repo.insert!(%MyApp.SomeSchema{})
#
# We recommend using the bang functions (`insert!`, `update!`
# and so on) as they will fail if something goes wrong.

alias MyApp.Chat

Chat.add_user!(%{email: "abc@gmail.com", password: Bcrypt.add_hash("1234567").password_hash})
Chat.add_user!(%{email: "xyz@gmail.com", password: Bcrypt.add_hash("abbcvvss").password_hash})
Chat.add_user!(%{email: "john@yahoomail.com", password: Bcrypt.add_hash("iamjohn123").password_hash})
Chat.add_user!(%{email: "paul@hotmail.com", password: Bcrypt.add_hash("iampaul987").password_hash})
Chat.add_user!(%{email: "king123@gmail.com", password: Bcrypt.add_hash("King@1234").password_hash})
