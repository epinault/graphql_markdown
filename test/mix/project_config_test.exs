defmodule GraphqlMarkdown.MixProjectConfigTest do
  use ExUnit.Case, async: true

  test "Hex dependency cooldown is 7 days" do
    assert Mix.Project.config()[:hex][:cooldown] == "7d"
  end
end
