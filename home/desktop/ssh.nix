{ ... }:

{
  # 鍵が既定名（id_ed25519 など）ではないので、github.com で使う鍵を明示する。
  # gcr の ssh-agent が署名に失敗しても鍵ファイルを直接使い、パスフレーズを聞いてくる。
  programs.ssh = {
    enable = true;
    # 旧来の `Host *` 既定値は出力しない（将来削除予定。OpenSSH の既定値で足りる）
    enableDefaultConfig = false;
    settings."github.com" = {
      IdentityFile = "~/.ssh/nusk_git";
      IdentitiesOnly = true;
      AddKeysToAgent = "yes";
    };
  };
}
