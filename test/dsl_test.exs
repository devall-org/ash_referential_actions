defmodule AshReferentialActions.DslTest do
  use ExUnit.Case, async: true

  @ash_no_depend_modules Ash.Resource.Dsl.sections()
                         |> Enum.find(&(&1.name == :relationships))
                         |> Map.fetch!(:entities)
                         |> Map.new(&{&1.target, &1.no_depend_modules})

  test "relationship entities keep Ash's no_depend_modules" do
    for %Spark.Dsl.Patch.AddEntity{entity: entity} <- AshReferentialActions.dsl_patches() do
      assert entity.no_depend_modules == Map.fetch!(@ash_no_depend_modules, entity.target),
             "#{entity.name} must not add compile dependencies Ash avoids"
    end
  end
end
