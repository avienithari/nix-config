{ buildGoModule }:

buildGoModule {
  pname = "purge";
  version = "0.1.0";

  src = fetchGit {
    url = "ssh://git@github.com/avienithari/purge.git";
    ref = "master";
    rev = "04284a1784bcb364634b1a8969a01e538cec9c08";
  };

  vendorHash = "sha256-NrkJF6hpFTflnowOUR7SR5kRF4OfbwKsxAsOtLqwRsg=";

  meta.mainProgram = "purge";
}
