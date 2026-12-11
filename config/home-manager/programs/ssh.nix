{ ... }:
{
    programs.ssh.enableDefaultConfig = false;
    programs.ssh.settings = {
        "*".SetEnv = {
            TERM = "xterm-256color";
        };
    };
}
